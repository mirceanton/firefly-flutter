import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:local_auth/local_auth.dart';

import '../offline/offline_queue_storage.dart';
import '../storage/app_lock_storage.dart';

final localAuthProvider = Provider<LocalAuthentication>((ref) {
  return LocalAuthentication();
});

/// Whether the device can even attempt a local authentication challenge —
/// biometric hardware, or a fallback device PIN/pattern/password. local_auth
/// has no web implementation at all, so any platform error here collapses
/// to "not supported" rather than throwing.
Future<bool> isBiometricLockSupported(LocalAuthentication auth) async {
  try {
    return await auth.isDeviceSupported();
  } catch (_) {
    return false;
  }
}

/// Runs a single authentication challenge. Never throws — cancellation,
/// hardware errors, and "not supported at all" (e.g. the web platform) all
/// collapse to `false`, since every caller just needs a yes/no.
Future<bool> tryAuthenticate(
  LocalAuthentication auth, {
  required String reason,
}) async {
  try {
    return await auth.authenticate(
      localizedReason: reason,
      biometricOnly: false,
      persistAcrossBackgrounding: true,
    );
  } catch (_) {
    return false;
  }
}

/// Persisted user preference: whether the app should require a biometric
/// (or device PIN/pattern/password, as the OS-level fallback) challenge on
/// launch and whenever the app returns from the background.
final appLockEnabledProvider =
    AsyncNotifierProvider<AppLockEnabledNotifier, bool>(
      AppLockEnabledNotifier.new,
    );

class AppLockEnabledNotifier extends AsyncNotifier<bool> {
  @override
  Future<bool> build() async {
    final prefs = await ref.watch(sharedPreferencesProvider.future);
    return AppLockStorage(prefs).read();
  }

  Future<void> setEnabled(bool enabled) async {
    final prefs = await ref.read(sharedPreferencesProvider.future);
    await AppLockStorage(prefs).save(enabled);
    state = AsyncData(enabled);
  }
}

/// In-memory, per-process session state: has the pending challenge been
/// satisfied since the app was last locked? Deliberately not persisted —
/// [lock] gets called again on cold start and (once wired to app lifecycle)
/// every return from the background, so this always starts `false`.
final appUnlockedProvider = NotifierProvider<AppUnlockedNotifier, bool>(
  AppUnlockedNotifier.new,
);

class AppUnlockedNotifier extends Notifier<bool> {
  @override
  bool build() => false;

  void unlock() => state = true;

  void lock() => state = false;
}
