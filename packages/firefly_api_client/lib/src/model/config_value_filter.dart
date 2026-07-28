//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'config_value_filter.g.dart';

class ConfigValueFilter extends EnumClass {

  /// Title of the configuration value.
  @BuiltValueEnumConst(wireName: r'configuration.is_demo_site')
  static const ConfigValueFilter configurationPeriodIsDemoSite = _$configurationPeriodIsDemoSite;
  /// Title of the configuration value.
  @BuiltValueEnumConst(wireName: r'configuration.permission_update_check')
  static const ConfigValueFilter configurationPeriodPermissionUpdateCheck = _$configurationPeriodPermissionUpdateCheck;
  /// Title of the configuration value.
  @BuiltValueEnumConst(wireName: r'configuration.last_update_check')
  static const ConfigValueFilter configurationPeriodLastUpdateCheck = _$configurationPeriodLastUpdateCheck;
  /// Title of the configuration value.
  @BuiltValueEnumConst(wireName: r'configuration.single_user_mode')
  static const ConfigValueFilter configurationPeriodSingleUserMode = _$configurationPeriodSingleUserMode;
  /// Title of the configuration value.
  @BuiltValueEnumConst(wireName: r'firefly.version')
  static const ConfigValueFilter fireflyPeriodVersion = _$fireflyPeriodVersion;
  /// Title of the configuration value.
  @BuiltValueEnumConst(wireName: r'firefly.default_location')
  static const ConfigValueFilter fireflyPeriodDefaultLocation = _$fireflyPeriodDefaultLocation;
  /// Title of the configuration value.
  @BuiltValueEnumConst(wireName: r'firefly.account_to_transaction')
  static const ConfigValueFilter fireflyPeriodAccountToTransaction = _$fireflyPeriodAccountToTransaction;
  /// Title of the configuration value.
  @BuiltValueEnumConst(wireName: r'firefly.allowed_opposing_types')
  static const ConfigValueFilter fireflyPeriodAllowedOpposingTypes = _$fireflyPeriodAllowedOpposingTypes;
  /// Title of the configuration value.
  @BuiltValueEnumConst(wireName: r'firefly.accountRoles')
  static const ConfigValueFilter fireflyPeriodAccountRoles = _$fireflyPeriodAccountRoles;
  /// Title of the configuration value.
  @BuiltValueEnumConst(wireName: r'firefly.valid_liabilities')
  static const ConfigValueFilter fireflyPeriodValidLiabilities = _$fireflyPeriodValidLiabilities;
  /// Title of the configuration value.
  @BuiltValueEnumConst(wireName: r'firefly.interest_periods')
  static const ConfigValueFilter fireflyPeriodInterestPeriods = _$fireflyPeriodInterestPeriods;
  /// Title of the configuration value.
  @BuiltValueEnumConst(wireName: r'firefly.enable_external_map')
  static const ConfigValueFilter fireflyPeriodEnableExternalMap = _$fireflyPeriodEnableExternalMap;
  /// Title of the configuration value.
  @BuiltValueEnumConst(wireName: r'firefly.expected_source_types')
  static const ConfigValueFilter fireflyPeriodExpectedSourceTypes = _$fireflyPeriodExpectedSourceTypes;
  /// Title of the configuration value.
  @BuiltValueEnumConst(wireName: r'app.timezone')
  static const ConfigValueFilter appPeriodTimezone = _$appPeriodTimezone;
  /// Title of the configuration value.
  @BuiltValueEnumConst(wireName: r'firefly.bill_periods')
  static const ConfigValueFilter fireflyPeriodBillPeriods = _$fireflyPeriodBillPeriods;
  /// Title of the configuration value.
  @BuiltValueEnumConst(wireName: r'firefly.credit_card_types')
  static const ConfigValueFilter fireflyPeriodCreditCardTypes = _$fireflyPeriodCreditCardTypes;
  /// Title of the configuration value.
  @BuiltValueEnumConst(wireName: r'firefly.languages')
  static const ConfigValueFilter fireflyPeriodLanguages = _$fireflyPeriodLanguages;
  /// Title of the configuration value.
  @BuiltValueEnumConst(wireName: r'firefly.valid_view_ranges')
  static const ConfigValueFilter fireflyPeriodValidViewRanges = _$fireflyPeriodValidViewRanges;
  /// Title of the configuration value.
  @BuiltValueEnumConst(wireName: r'cer.enabled')
  static const ConfigValueFilter cerPeriodEnabled = _$cerPeriodEnabled;
  /// Title of the configuration value.
  @BuiltValueEnumConst(wireName: r'firefly.preselected_accounts')
  static const ConfigValueFilter fireflyPeriodPreselectedAccounts = _$fireflyPeriodPreselectedAccounts;
  /// Title of the configuration value.
  @BuiltValueEnumConst(wireName: r'firefly.rule-actions')
  static const ConfigValueFilter fireflyPeriodRuleActions = _$fireflyPeriodRuleActions;
  /// Title of the configuration value.
  @BuiltValueEnumConst(wireName: r'firefly.context-rule-actions')
  static const ConfigValueFilter fireflyPeriodContextRuleActions = _$fireflyPeriodContextRuleActions;
  /// Title of the configuration value.
  @BuiltValueEnumConst(wireName: r'search.operators')
  static const ConfigValueFilter searchPeriodOperators = _$searchPeriodOperators;
  /// Title of the configuration value.
  @BuiltValueEnumConst(wireName: r'webhook.triggers')
  static const ConfigValueFilter webhookPeriodTriggers = _$webhookPeriodTriggers;
  /// Title of the configuration value.
  @BuiltValueEnumConst(wireName: r'webhook.responses')
  static const ConfigValueFilter webhookPeriodResponses = _$webhookPeriodResponses;
  /// Title of the configuration value.
  @BuiltValueEnumConst(wireName: r'webhook.deliveries')
  static const ConfigValueFilter webhookPeriodDeliveries = _$webhookPeriodDeliveries;

  static Serializer<ConfigValueFilter> get serializer => _$configValueFilterSerializer;

  const ConfigValueFilter._(String name): super(name);

  static BuiltSet<ConfigValueFilter> get values => _$values;
  static ConfigValueFilter valueOf(String name) => _$valueOf(name);
}

/// Optionally, enum_class can generate a mixin to go with your enum for use
/// with Angular. It exposes your enum constants as getters. So, if you mix it
/// in to your Dart component class, the values become available to the
/// corresponding Angular template.
///
/// Trigger mixin generation by writing a line like this one next to your enum.
abstract class ConfigValueFilterMixin = Object with _$ConfigValueFilterMixin;

