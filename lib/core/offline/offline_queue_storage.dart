import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'offline_queue_entry.dart';

final sharedPreferencesProvider = FutureProvider<SharedPreferences>((ref) {
  return SharedPreferences.getInstance();
});

class OfflineQueueStorage {
  OfflineQueueStorage(this._prefs);

  final SharedPreferences _prefs;

  static const _key = 'offline_transaction_queue';

  List<OfflineQueueEntry> readAll() {
    final raw = _prefs.getStringList(_key) ?? const [];
    return [
      for (final entry in raw)
        OfflineQueueEntry.fromJson(jsonDecode(entry) as Map<String, dynamic>),
    ];
  }

  Future<void> _writeAll(List<OfflineQueueEntry> entries) {
    return _prefs.setStringList(_key, [
      for (final entry in entries) jsonEncode(entry.toJson()),
    ]);
  }

  Future<void> add(OfflineQueueEntry entry) {
    return _writeAll([...readAll(), entry]);
  }

  Future<void> remove(String id) {
    return _writeAll(readAll().where((e) => e.id != id).toList());
  }

  Future<void> updateError(String id, String? message) {
    return _writeAll([
      for (final entry in readAll())
        if (entry.id == id) entry.withError(message) else entry,
    ]);
  }
}
