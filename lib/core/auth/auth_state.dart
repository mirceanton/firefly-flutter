import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../network/firefly_api.dart';
import '../network/firefly_exception.dart';
import '../storage/credentials_storage.dart';

sealed class AuthState {
  const AuthState();
}

class Unauthenticated extends AuthState {
  const Unauthenticated();
}

class Authenticated extends AuthState {
  const Authenticated(this.credentials);

  final FireflyCredentials credentials;
}

class AuthNotifier extends AsyncNotifier<AuthState> {
  @override
  Future<AuthState> build() async {
    final credentials = await ref.watch(credentialsStorageProvider).read();
    if (credentials == null) return const Unauthenticated();
    return Authenticated(credentials);
  }

  /// Tests the given credentials against `/api/v1/about`, and persists them
  /// only if the connection succeeds. Throws [FireflyException] on failure,
  /// leaving any previously-stored session untouched.
  Future<void> connectAndSave({
    required String baseUrl,
    required String pat,
  }) async {
    final credentials = FireflyCredentials(
      baseUrl: _normalizeBaseUrl(baseUrl),
      pat: pat.trim(),
    );

    state = const AsyncLoading<AuthState>();
    try {
      final client = buildFireflyClient(credentials);
      await client.getAboutApi().getAbout();
      await ref.read(credentialsStorageProvider).save(credentials);
      state = AsyncData(Authenticated(credentials));
    } on DioException catch (e, st) {
      final exception = FireflyException.fromDioException(e);
      state = AsyncError<AuthState>(exception, st);
      throw exception;
    } catch (e, st) {
      state = AsyncError<AuthState>(e, st);
      rethrow;
    }
  }

  Future<void> signOut() async {
    await ref.read(credentialsStorageProvider).clear();
    state = const AsyncData(Unauthenticated());
  }

  static String _normalizeBaseUrl(String input) {
    var url = input.trim();
    if (!url.startsWith('http://') && !url.startsWith('https://')) {
      url = 'https://$url';
    }
    while (url.endsWith('/')) {
      url = url.substring(0, url.length - 1);
    }
    return url;
  }
}

final authNotifierProvider = AsyncNotifierProvider<AuthNotifier, AuthState>(
  AuthNotifier.new,
);
