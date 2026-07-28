import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:firefly_api_client/firefly_api_client.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import '../../features/transactions/application/transactions_providers.dart';
import '../network/firefly_api.dart';
import '../network/firefly_exception.dart';
import 'offline_queue_entry.dart';
import 'offline_queue_storage.dart';

const _uuid = Uuid();

class OfflineQueueNotifier extends AsyncNotifier<List<OfflineQueueEntry>> {
  @override
  Future<List<OfflineQueueEntry>> build() async {
    return (await _storage()).readAll();
  }

  Future<OfflineQueueStorage> _storage() async {
    return OfflineQueueStorage(
      await ref.read(sharedPreferencesProvider.future),
    );
  }

  Future<void> enqueue(
    TransactionStore store, {
    required String summary,
  }) async {
    final payloadJson = jsonEncode(
      standardSerializers.serializeWith(TransactionStore.serializer, store),
    );
    final entry = OfflineQueueEntry(
      id: _uuid.v4(),
      summary: summary,
      createdAt: DateTime.now(),
      payloadJson: payloadJson,
    );
    await (await _storage()).add(entry);
    state = AsyncData([...?state.value, entry]);
  }

  /// Returns true if the entry synced (and was removed from the queue).
  Future<bool> _syncOne(OfflineQueueEntry entry) async {
    try {
      final decoded = jsonDecode(entry.payloadJson);
      final store = standardSerializers.deserializeWith(
        TransactionStore.serializer,
        decoded,
      );
      if (store == null) {
        throw StateError('Could not decode a queued transaction.');
      }
      await ref
          .read(transactionsApiProvider)
          .storeTransaction(transactionStore: store);
      await (await _storage()).remove(entry.id);
      return true;
    } on DioException catch (e) {
      // Still offline (or Firefly unreachable): leave it pending, try again
      // next reconnect. Anything else (validation error, 401, ...) won't
      // fix itself on retry, so surface it and stop auto-retrying.
      if (isConnectivityError(e)) return false;
      await (await _storage()).updateError(
        entry.id,
        FireflyException.fromDioException(e).message,
      );
      return false;
    }
  }

  /// Attempts every pending (non-failed) entry. Called on reconnect and
  /// whenever the app (re)authenticates.
  Future<void> syncAll() async {
    final current = state.value ?? const [];
    if (current.isEmpty) return;
    var anySucceeded = false;
    for (final entry in current) {
      if (entry.isFailed) continue;
      if (await _syncOne(entry)) anySucceeded = true;
    }
    state = AsyncData((await _storage()).readAll());
    if (anySucceeded) ref.invalidate(transactionsListProvider);
  }

  Future<void> retry(String id) async {
    final entry = (state.value ?? const []).where((e) => e.id == id);
    if (entry.isEmpty) return;
    final ok = await _syncOne(entry.first);
    state = AsyncData((await _storage()).readAll());
    if (ok) ref.invalidate(transactionsListProvider);
  }

  Future<void> discard(String id) async {
    await (await _storage()).remove(id);
    state = AsyncData((await _storage()).readAll());
  }
}

final offlineQueueProvider =
    AsyncNotifierProvider<OfflineQueueNotifier, List<OfflineQueueEntry>>(
      OfflineQueueNotifier.new,
    );
