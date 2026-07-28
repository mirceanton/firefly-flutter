//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

import 'package:dio/dio.dart';
import 'package:built_value/serializer.dart';
import 'package:firefly_api_client/src/serializers.dart';
import 'package:firefly_api_client/src/auth/api_key_auth.dart';
import 'package:firefly_api_client/src/auth/basic_auth.dart';
import 'package:firefly_api_client/src/auth/bearer_auth.dart';
import 'package:firefly_api_client/src/auth/oauth.dart';
import 'package:firefly_api_client/src/api/about_api.dart';
import 'package:firefly_api_client/src/api/accounts_api.dart';
import 'package:firefly_api_client/src/api/attachments_api.dart';
import 'package:firefly_api_client/src/api/autocomplete_api.dart';
import 'package:firefly_api_client/src/api/available_budgets_api.dart';
import 'package:firefly_api_client/src/api/bills_api.dart';
import 'package:firefly_api_client/src/api/budgets_api.dart';
import 'package:firefly_api_client/src/api/categories_api.dart';
import 'package:firefly_api_client/src/api/charts_api.dart';
import 'package:firefly_api_client/src/api/configuration_api.dart';
import 'package:firefly_api_client/src/api/currencies_api.dart';
import 'package:firefly_api_client/src/api/currency_exchange_rates_api.dart';
import 'package:firefly_api_client/src/api/data_api.dart';
import 'package:firefly_api_client/src/api/insight_api.dart';
import 'package:firefly_api_client/src/api/links_api.dart';
import 'package:firefly_api_client/src/api/object_groups_api.dart';
import 'package:firefly_api_client/src/api/piggy_banks_api.dart';
import 'package:firefly_api_client/src/api/preferences_api.dart';
import 'package:firefly_api_client/src/api/recurrences_api.dart';
import 'package:firefly_api_client/src/api/rule_groups_api.dart';
import 'package:firefly_api_client/src/api/rules_api.dart';
import 'package:firefly_api_client/src/api/search_api.dart';
import 'package:firefly_api_client/src/api/summary_api.dart';
import 'package:firefly_api_client/src/api/tags_api.dart';
import 'package:firefly_api_client/src/api/transactions_api.dart';
import 'package:firefly_api_client/src/api/user_groups_api.dart';
import 'package:firefly_api_client/src/api/users_api.dart';
import 'package:firefly_api_client/src/api/webhooks_api.dart';

class FireflyApiClient {
  static const String basePath = r'https://demo.firefly-iii.org/api';

  final Dio dio;
  final Serializers serializers;

  FireflyApiClient({
    Dio? dio,
    Serializers? serializers,
    String? basePathOverride,
    List<Interceptor>? interceptors,
  })  : this.serializers = serializers ?? standardSerializers,
        this.dio = dio ??
            Dio(BaseOptions(
              baseUrl: basePathOverride ?? basePath,
              connectTimeout: const Duration(milliseconds: 5000),
              receiveTimeout: const Duration(milliseconds: 3000),
            )) {
    if (interceptors == null) {
      this.dio.interceptors.addAll([
        OAuthInterceptor(),
        BasicAuthInterceptor(),
        BearerAuthInterceptor(),
        ApiKeyAuthInterceptor(),
      ]);
    } else {
      this.dio.interceptors.addAll(interceptors);
    }
  }

  void setOAuthToken(String name, String token) {
    if (this.dio.interceptors.any((i) => i is OAuthInterceptor)) {
      (this.dio.interceptors.firstWhere((i) => i is OAuthInterceptor) as OAuthInterceptor).tokens[name] = token;
    }
  }

  /// Removes the OAuth token associated with the given [name].
  ///
  /// If no [OAuthInterceptor] is registered or no token exists for the given
  /// [name], this method has no effect.
  void removeOAuthToken(String name) {
    if (this.dio.interceptors.any((i) => i is OAuthInterceptor)) {
      (this.dio.interceptors.firstWhere((i) => i is OAuthInterceptor) as OAuthInterceptor).tokens.remove(name);
    }
  }

  void setBearerAuth(String name, String token) {
    if (this.dio.interceptors.any((i) => i is BearerAuthInterceptor)) {
      (this.dio.interceptors.firstWhere((i) => i is BearerAuthInterceptor) as BearerAuthInterceptor).tokens[name] = token;
    }
  }

  /// Removes the bearer authentication token associated with the given [name].
  ///
  /// If no [BearerAuthInterceptor] is registered or no token exists for the
  /// given [name], this method has no effect.
  void removeBearerAuth(String name) {
    if (this.dio.interceptors.any((i) => i is BearerAuthInterceptor)) {
      (this.dio.interceptors.firstWhere((i) => i is BearerAuthInterceptor) as BearerAuthInterceptor).tokens.remove(name);
    }
  }

  void setBasicAuth(String name, String username, String password) {
    if (this.dio.interceptors.any((i) => i is BasicAuthInterceptor)) {
      (this.dio.interceptors.firstWhere((i) => i is BasicAuthInterceptor) as BasicAuthInterceptor).authInfo[name] = BasicAuthInfo(username, password);
    }
  }

  /// Removes the basic authentication credentials associated with the given [name].
  ///
  /// If no [BasicAuthInterceptor] is registered or no credentials exist for the
  /// given [name], this method has no effect.
  void removeBasicAuth(String name) {
    if (this.dio.interceptors.any((i) => i is BasicAuthInterceptor)) {
      (this.dio.interceptors.firstWhere((i) => i is BasicAuthInterceptor) as BasicAuthInterceptor).authInfo.remove(name);
    }
  }

  void setApiKey(String name, String apiKey) {
    if (this.dio.interceptors.any((i) => i is ApiKeyAuthInterceptor)) {
      (this.dio.interceptors.firstWhere((element) => element is ApiKeyAuthInterceptor) as ApiKeyAuthInterceptor).apiKeys[name] = apiKey;
    }
  }

  /// Removes the API key associated with the given [name].
  ///
  /// If no [ApiKeyAuthInterceptor] is registered or no API key exists for the
  /// given [name], this method has no effect.
  void removeApiKey(String name) {
    if (this.dio.interceptors.any((i) => i is ApiKeyAuthInterceptor)) {
      (this.dio.interceptors.firstWhere((element) => element is ApiKeyAuthInterceptor) as ApiKeyAuthInterceptor).apiKeys.remove(name);
    }
  }

  /// Get AboutApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  AboutApi getAboutApi() {
    return AboutApi(dio, serializers);
  }

  /// Get AccountsApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  AccountsApi getAccountsApi() {
    return AccountsApi(dio, serializers);
  }

  /// Get AttachmentsApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  AttachmentsApi getAttachmentsApi() {
    return AttachmentsApi(dio, serializers);
  }

  /// Get AutocompleteApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  AutocompleteApi getAutocompleteApi() {
    return AutocompleteApi(dio, serializers);
  }

  /// Get AvailableBudgetsApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  AvailableBudgetsApi getAvailableBudgetsApi() {
    return AvailableBudgetsApi(dio, serializers);
  }

  /// Get BillsApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  BillsApi getBillsApi() {
    return BillsApi(dio, serializers);
  }

  /// Get BudgetsApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  BudgetsApi getBudgetsApi() {
    return BudgetsApi(dio, serializers);
  }

  /// Get CategoriesApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  CategoriesApi getCategoriesApi() {
    return CategoriesApi(dio, serializers);
  }

  /// Get ChartsApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  ChartsApi getChartsApi() {
    return ChartsApi(dio, serializers);
  }

  /// Get ConfigurationApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  ConfigurationApi getConfigurationApi() {
    return ConfigurationApi(dio, serializers);
  }

  /// Get CurrenciesApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  CurrenciesApi getCurrenciesApi() {
    return CurrenciesApi(dio, serializers);
  }

  /// Get CurrencyExchangeRatesApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  CurrencyExchangeRatesApi getCurrencyExchangeRatesApi() {
    return CurrencyExchangeRatesApi(dio, serializers);
  }

  /// Get DataApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  DataApi getDataApi() {
    return DataApi(dio, serializers);
  }

  /// Get InsightApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  InsightApi getInsightApi() {
    return InsightApi(dio, serializers);
  }

  /// Get LinksApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  LinksApi getLinksApi() {
    return LinksApi(dio, serializers);
  }

  /// Get ObjectGroupsApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  ObjectGroupsApi getObjectGroupsApi() {
    return ObjectGroupsApi(dio, serializers);
  }

  /// Get PiggyBanksApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  PiggyBanksApi getPiggyBanksApi() {
    return PiggyBanksApi(dio, serializers);
  }

  /// Get PreferencesApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  PreferencesApi getPreferencesApi() {
    return PreferencesApi(dio, serializers);
  }

  /// Get RecurrencesApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  RecurrencesApi getRecurrencesApi() {
    return RecurrencesApi(dio, serializers);
  }

  /// Get RuleGroupsApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  RuleGroupsApi getRuleGroupsApi() {
    return RuleGroupsApi(dio, serializers);
  }

  /// Get RulesApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  RulesApi getRulesApi() {
    return RulesApi(dio, serializers);
  }

  /// Get SearchApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  SearchApi getSearchApi() {
    return SearchApi(dio, serializers);
  }

  /// Get SummaryApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  SummaryApi getSummaryApi() {
    return SummaryApi(dio, serializers);
  }

  /// Get TagsApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  TagsApi getTagsApi() {
    return TagsApi(dio, serializers);
  }

  /// Get TransactionsApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  TransactionsApi getTransactionsApi() {
    return TransactionsApi(dio, serializers);
  }

  /// Get UserGroupsApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  UserGroupsApi getUserGroupsApi() {
    return UserGroupsApi(dio, serializers);
  }

  /// Get UsersApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  UsersApi getUsersApi() {
    return UsersApi(dio, serializers);
  }

  /// Get WebhooksApi instance, base route and serializer can be overridden by a given but be careful,
  /// by doing that all interceptors will not be executed
  WebhooksApi getWebhooksApi() {
    return WebhooksApi(dio, serializers);
  }
}
