import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

/// The physical payment sources this app knows how to recognize from
/// captured notifications (see `notification_parsers.dart`). Deliberately a
/// fixed enum rather than a dynamic registry: supporting a new bank always
/// means writing a new parser, so the enum already tracks the real unit of
/// extensibility.
enum NotificationSourceAccount { revolut, raiffeisen, ticketRestaurant }

extension NotificationSourceAccountLabel on NotificationSourceAccount {
  String get label {
    switch (this) {
      case NotificationSourceAccount.revolut:
        return 'Revolut';
      case NotificationSourceAccount.raiffeisen:
        return 'Raiffeisen';
      case NotificationSourceAccount.ticketRestaurant:
        return 'Ticket Restaurant';
    }
  }
}

/// Persists notification-review state: which candidate transactions the
/// user already resolved (added to Firefly or dismissed), and which Firefly
/// asset account each [NotificationSourceAccount] maps to.
///
/// Resolved candidates are tracked by id rather than a file offset into the
/// capture log, since the whole (small, personal) capture file is re-parsed
/// and re-correlated on every read — see `notification_review_providers.dart`.
///
/// Written from two isolates: the UI's, and the headless capture engine's
/// (`capture_background.dart`, e.g. a notification's "Save" button). Each
/// keeps its own in-memory copy of [SharedPreferences], so read-modify-write
/// updates reload first to avoid overwriting the other isolate's changes.
class NotificationReviewStorage {
  NotificationReviewStorage(this._prefs);

  final SharedPreferences _prefs;

  static const _resolvedIdsKey = 'notification_review_resolved_ids';
  static const _sourceMappingKey = 'notification_review_source_accounts';
  static const _alertedIdsKey = 'notification_review_alerted_ids';

  Set<String> resolvedIds() {
    return (_prefs.getStringList(_resolvedIdsKey) ?? const []).toSet();
  }

  Future<void> markResolved(String id) async {
    await _prefs.reload();
    final ids = resolvedIds()..add(id);
    await _prefs.setStringList(_resolvedIdsKey, ids.toList());
  }

  /// Undoes [markResolved] — puts a dismissed candidate back in the queue.
  Future<void> unmarkResolved(String id) async {
    await _prefs.reload();
    final ids = resolvedIds()..remove(id);
    await _prefs.setStringList(_resolvedIdsKey, ids.toList());
  }

  /// Candidates a "captured transaction" notification was already posted
  /// for, so re-processing the capture log doesn't alert on them again.
  Set<String> alertedIds() {
    return (_prefs.getStringList(_alertedIdsKey) ?? const []).toSet();
  }

  Future<void> saveAlertedIds(Set<String> ids) {
    return _prefs.setStringList(_alertedIdsKey, ids.toList());
  }

  Map<NotificationSourceAccount, String> sourceAccountMapping() {
    final raw = _prefs.getString(_sourceMappingKey);
    if (raw == null) return {};
    final decoded = jsonDecode(raw) as Map<String, dynamic>;
    final mapping = <NotificationSourceAccount, String>{};
    for (final source in NotificationSourceAccount.values) {
      final accountId = decoded[source.name] as String?;
      if (accountId != null) mapping[source] = accountId;
    }
    return mapping;
  }

  Future<void> saveSourceAccountMapping(
    NotificationSourceAccount source,
    String? accountId,
  ) {
    final mapping = sourceAccountMapping();
    if (accountId == null) {
      mapping.remove(source);
    } else {
      mapping[source] = accountId;
    }
    final encoded = jsonEncode({
      for (final entry in mapping.entries) entry.key.name: entry.value,
    });
    return _prefs.setString(_sourceMappingKey, encoded);
  }
}
