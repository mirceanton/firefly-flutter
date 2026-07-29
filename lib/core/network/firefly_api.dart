import 'package:dio/dio.dart';
import 'package:firefly_api_client/firefly_api_client.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../auth/auth_state.dart';
import '../storage/credentials_storage.dart';

/// Builds a fresh, fully-authenticated [FireflyApiClient] for the given
/// credentials. Kept as a plain function (rather than a provider) so it can
/// be used both by [fireflyApiClientProvider] and by the auth flow to test a
/// candidate connection before it's saved.
FireflyApiClient buildFireflyClient(FireflyCredentials credentials) {
  final baseUrl = credentials.baseUrl.endsWith('/')
      ? credentials.baseUrl.substring(0, credentials.baseUrl.length - 1)
      : credentials.baseUrl;
  final dio = Dio(
    BaseOptions(
      baseUrl: '$baseUrl/api',
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 20),
      // Without this, Firefly's Laravel backend can't tell an XHR apart from
      // a browser navigation and responds to validation failures (422) with
      // a redirect-to-login-flavored 302 instead of a JSON error body. On
      // web that redirect then gets blocked by CORS before Dio ever sees a
      // status code, surfacing as an opaque "connection error" instead of
      // the actual field-level validation message.
      headers: {'Accept': 'application/json'},
    ),
  );
  if (kDebugMode) {
    dio.interceptors.add(
      LogInterceptor(requestBody: false, responseBody: false),
    );
  }
  final client = FireflyApiClient(dio: dio);
  client.setBearerAuth('local_bearer_auth', credentials.pat);
  return client;
}

/// The active client, rebuilt whenever the authenticated credentials change.
/// Only valid to read while [authNotifierProvider] holds [Authenticated].
final fireflyApiClientProvider = Provider<FireflyApiClient>((ref) {
  final authState = ref.watch(authNotifierProvider).value;
  if (authState is! Authenticated) {
    throw StateError('Firefly API client requested while unauthenticated');
  }
  return buildFireflyClient(authState.credentials);
});

final accountsApiProvider = Provider<AccountsApi>(
  (ref) => ref.watch(fireflyApiClientProvider).getAccountsApi(),
);
final budgetsApiProvider = Provider<BudgetsApi>(
  (ref) => ref.watch(fireflyApiClientProvider).getBudgetsApi(),
);
final transactionsApiProvider = Provider<TransactionsApi>(
  (ref) => ref.watch(fireflyApiClientProvider).getTransactionsApi(),
);
final categoriesApiProvider = Provider<CategoriesApi>(
  (ref) => ref.watch(fireflyApiClientProvider).getCategoriesApi(),
);
final tagsApiProvider = Provider<TagsApi>(
  (ref) => ref.watch(fireflyApiClientProvider).getTagsApi(),
);
final attachmentsApiProvider = Provider<AttachmentsApi>(
  (ref) => ref.watch(fireflyApiClientProvider).getAttachmentsApi(),
);
final chartsApiProvider = Provider<ChartsApi>(
  (ref) => ref.watch(fireflyApiClientProvider).getChartsApi(),
);
final insightApiProvider = Provider<InsightApi>(
  (ref) => ref.watch(fireflyApiClientProvider).getInsightApi(),
);
final summaryApiProvider = Provider<SummaryApi>(
  (ref) => ref.watch(fireflyApiClientProvider).getSummaryApi(),
);
final autocompleteApiProvider = Provider<AutocompleteApi>(
  (ref) => ref.watch(fireflyApiClientProvider).getAutocompleteApi(),
);
final searchApiProvider = Provider<SearchApi>(
  (ref) => ref.watch(fireflyApiClientProvider).getSearchApi(),
);
final aboutApiProvider = Provider<AboutApi>(
  (ref) => ref.watch(fireflyApiClientProvider).getAboutApi(),
);
