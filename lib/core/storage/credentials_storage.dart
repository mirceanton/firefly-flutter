import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class FireflyCredentials {
  const FireflyCredentials({required this.baseUrl, required this.pat});

  final String baseUrl;
  final String pat;
}

/// Wraps [FlutterSecureStorage] for the two pieces of state that make up a
/// Firefly III connection: instance URL and Personal Access Token.
class CredentialsStorage {
  CredentialsStorage(this._storage);

  final FlutterSecureStorage _storage;

  static const _baseUrlKey = 'firefly_base_url';
  static const _patKey = 'firefly_pat';

  Future<FireflyCredentials?> read() async {
    final baseUrl = await _storage.read(key: _baseUrlKey);
    final pat = await _storage.read(key: _patKey);
    if (baseUrl == null || baseUrl.isEmpty || pat == null || pat.isEmpty) {
      return null;
    }
    return FireflyCredentials(baseUrl: baseUrl, pat: pat);
  }

  Future<void> save(FireflyCredentials credentials) async {
    await _storage.write(key: _baseUrlKey, value: credentials.baseUrl);
    await _storage.write(key: _patKey, value: credentials.pat);
  }

  Future<void> clear() async {
    await _storage.delete(key: _baseUrlKey);
    await _storage.delete(key: _patKey);
  }
}

final secureStorageProvider = Provider<FlutterSecureStorage>((ref) {
  return const FlutterSecureStorage();
});

final credentialsStorageProvider = Provider<CredentialsStorage>((ref) {
  return CredentialsStorage(ref.watch(secureStorageProvider));
});
