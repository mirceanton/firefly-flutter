import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../core/native/notification_capture.dart';
import '../../../core/offline/offline_queue_storage.dart';
import '../../../core/storage/notification_review_storage.dart';
import '../domain/capture_record.dart';
import '../domain/notification_candidate.dart';
import '../domain/notification_correlator.dart';
import '../domain/notification_parsers.dart';

export '../../../core/storage/notification_review_storage.dart'
    show NotificationSourceAccount, NotificationSourceAccountLabel;

/// Which Firefly asset account each [NotificationSourceAccount] maps to,
/// configured in Settings. A candidate whose source has no mapping yet
/// can't be turned into a transaction — see `notification_review_screen.dart`.
final notificationSourceMappingProvider =
    AsyncNotifierProvider<
      NotificationSourceMappingNotifier,
      Map<NotificationSourceAccount, String>
    >(NotificationSourceMappingNotifier.new);

class NotificationSourceMappingNotifier
    extends AsyncNotifier<Map<NotificationSourceAccount, String>> {
  @override
  Future<Map<NotificationSourceAccount, String>> build() async {
    final prefs = await ref.watch(sharedPreferencesProvider.future);
    return NotificationReviewStorage(prefs).sourceAccountMapping();
  }

  Future<void> setAccount(
    NotificationSourceAccount source,
    String? accountId,
  ) async {
    final prefs = await ref.read(sharedPreferencesProvider.future);
    await NotificationReviewStorage(
      prefs,
    ).saveSourceAccountMapping(source, accountId);
    final current = {...?state.value};
    if (accountId == null) {
      current.remove(source);
    } else {
      current[source] = accountId;
    }
    state = AsyncData(current);
  }
}

/// Candidate transactions parsed and correlated from the raw notification
/// capture file, minus whatever the user already resolved (added or
/// dismissed). See `notification_correlator.dart` for how a bank app's
/// notification and Google Wallet's tap-to-pay notification for the same
/// purchase get merged into one candidate.
final notificationCandidatesProvider =
    AsyncNotifierProvider<
      NotificationCandidatesNotifier,
      List<NotificationCandidate>
    >(NotificationCandidatesNotifier.new);

class NotificationCandidatesNotifier
    extends AsyncNotifier<List<NotificationCandidate>> {
  @override
  Future<List<NotificationCandidate>> build() async {
    final prefs = await ref.watch(sharedPreferencesProvider.future);
    return _computePending(prefs);
  }

  Future<List<NotificationCandidate>> _computePending(
    SharedPreferences prefs,
  ) async {
    final file = await notificationCaptureFile();
    final contents = file.existsSync() ? await file.readAsString() : '';
    final events = [
      for (final record in parseCaptureFile(contents))
        ?parseNotification(record),
    ];
    final candidates = correlate(events);
    final resolved = NotificationReviewStorage(prefs).resolvedIds();
    return [
      for (final candidate in candidates)
        if (!resolved.contains(candidate.id)) candidate,
    ];
  }

  /// Marks a candidate as handled (added to Firefly, or dismissed) so it
  /// drops out of the review queue.
  Future<void> resolve(String id) async {
    final prefs = await ref.read(sharedPreferencesProvider.future);
    await NotificationReviewStorage(prefs).markResolved(id);
    state = AsyncData(await _computePending(prefs));
  }
}
