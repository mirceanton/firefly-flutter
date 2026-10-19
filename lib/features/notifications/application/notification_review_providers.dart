import 'package:built_collection/built_collection.dart';
import 'package:dio/dio.dart';
import 'package:firefly_api_client/firefly_api_client.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../core/native/notification_capture.dart';
import '../../../core/network/firefly_api.dart';
import '../../../core/network/firefly_exception.dart';
import '../../../core/offline/offline_queue.dart';
import '../../../core/offline/offline_queue_storage.dart';
import '../../../core/providers/ledger_revision_provider.dart';
import '../../../core/storage/notification_review_storage.dart';
import '../domain/capture_record.dart';
import '../domain/notification_candidate.dart';
import '../domain/notification_correlator.dart';
import '../domain/notification_parsers.dart';

export '../../../core/storage/notification_review_storage.dart'
    show NotificationSourceAccount, NotificationSourceAccountLabel;

/// Which Firefly asset account each [NotificationSourceAccount] maps to,
/// configured in Settings or from the capture review pager. A candidate
/// whose source has no mapping yet can't be saved as-is.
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

/// How [NotificationCandidatesNotifier.quickSave] got the transaction to
/// Firefly.
enum QuickSaveOutcome {
  saved,

  /// Firefly was unreachable — it's in the offline queue instead, same as
  /// the transaction form does.
  queued,
}

/// The withdrawal a candidate turns into when saved without edits: the
/// merchant as payee and description, no category/budget/tags.
TransactionStore candidateTransactionStore(
  NotificationCandidate candidate,
  String accountId,
) {
  final merchant = candidate.merchant?.trim();
  final hasMerchant = merchant != null && merchant.isNotEmpty;
  final split = TransactionSplitStoreBuilder()
    ..type = TransactionTypeProperty.withdrawal
    // built_value's DateTime serializer requires UTC.
    ..date = candidate.timestamp.toUtc()
    ..amount = candidate.amount.toStringAsFixed(2)
    ..description = hasMerchant ? merchant : 'Transaction'
    ..sourceId = accountId
    ..destinationName = hasMerchant ? merchant : null;
  return (TransactionStoreBuilder()
        ..transactions = ListBuilder<TransactionSplitStore>([split.build()]))
      .build();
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
    // The headless capture engine resolves candidates too (a notification's
    // "Save" button) — pick up its writes.
    await prefs.reload();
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

  /// Re-reads the capture log. The list used to be read once per process
  /// and never again, so anything captured while the app sat in memory
  /// stayed invisible until Android happened to kill it — now this runs on
  /// every resume and whenever the native side reports a new capture.
  /// Keeps showing the previous list while it runs, and on failure.
  Future<void> refresh() async {
    final prefs = await ref.read(sharedPreferencesProvider.future);
    try {
      state = AsyncData(await _computePending(prefs));
    } catch (e, st) {
      if (!state.hasValue) state = AsyncError(e, st);
    }
  }

  /// Marks a candidate as handled (added to Firefly, or dismissed) so it
  /// drops out of the review queue, and clears its notification.
  Future<void> resolve(String id) async {
    final prefs = await ref.read(sharedPreferencesProvider.future);
    await NotificationReviewStorage(prefs).markResolved(id);
    try {
      await cancelCaptureNotification(id);
    } on PlatformException {
      // Best-effort: a stale notification is harmless, tapping it just
      // opens a review queue that no longer has that candidate.
    } on MissingPluginException {
      // The headless engine doesn't have the UI channel — the native side
      // clears the notification itself there.
    }
    state = AsyncData(await _computePending(prefs));
  }

  /// Puts a dismissed candidate back in the queue (the review pager's Undo).
  Future<void> unresolve(String id) async {
    final prefs = await ref.read(sharedPreferencesProvider.future);
    await NotificationReviewStorage(prefs).unmarkResolved(id);
    state = AsyncData(await _computePending(prefs));
  }

  /// Submits [candidate] to Firefly as-is (see [candidateTransactionStore])
  /// and resolves it. Throws [FireflyException] if Firefly rejected it.
  Future<QuickSaveOutcome> quickSave(
    NotificationCandidate candidate,
    String accountId,
  ) async {
    final store = candidateTransactionStore(candidate, accountId);
    QuickSaveOutcome outcome;
    try {
      await ref
          .read(transactionsApiProvider)
          .storeTransaction(transactionStore: store);
      ref.read(ledgerRevisionProvider.notifier).bump();
      outcome = QuickSaveOutcome.saved;
    } on DioException catch (e) {
      if (!isConnectivityError(e)) throw FireflyException.fromDioException(e);
      final description = store.transactions.first.description;
      await ref
          .read(offlineQueueProvider.notifier)
          .enqueue(
            store,
            summary: '$description · ${candidate.amount.toStringAsFixed(2)}',
          );
      outcome = QuickSaveOutcome.queued;
    }
    await resolve(candidate.id);
    return outcome;
  }
}

/// Bumped when a capture notification is tapped while the app is already
/// running — `CaptureOpenRequestListener` reacts by fetching and handling
/// the pending open request.
final captureOpenSignalProvider =
    NotifierProvider<CaptureOpenSignalNotifier, int>(
      CaptureOpenSignalNotifier.new,
    );

class CaptureOpenSignalNotifier extends Notifier<int> {
  @override
  int build() => 0;

  void bump() => state++;
}
