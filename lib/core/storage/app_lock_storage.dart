import 'package:shared_preferences/shared_preferences.dart';

/// Whether the app should require a biometric challenge (fingerprint/face)
/// before showing any data — an additional local gate on top of the stored
/// Firefly credentials, not a replacement for them.
class AppLockStorage {
  AppLockStorage(this._prefs);

  final SharedPreferences _prefs;

  static const _enabledKey = 'app_lock_enabled';

  bool read() => _prefs.getBool(_enabledKey) ?? false;

  Future<void> save(bool enabled) => _prefs.setBool(_enabledKey, enabled);
}
