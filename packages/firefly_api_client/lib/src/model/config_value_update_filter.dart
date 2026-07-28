//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'config_value_update_filter.g.dart';

class ConfigValueUpdateFilter extends EnumClass {

  @BuiltValueEnumConst(wireName: r'configuration.is_demo_site')
  static const ConfigValueUpdateFilter configurationPeriodIsDemoSite = _$configurationPeriodIsDemoSite;
  @BuiltValueEnumConst(wireName: r'configuration.permission_update_check')
  static const ConfigValueUpdateFilter configurationPeriodPermissionUpdateCheck = _$configurationPeriodPermissionUpdateCheck;
  @BuiltValueEnumConst(wireName: r'configuration.last_update_check')
  static const ConfigValueUpdateFilter configurationPeriodLastUpdateCheck = _$configurationPeriodLastUpdateCheck;
  @BuiltValueEnumConst(wireName: r'configuration.single_user_mode')
  static const ConfigValueUpdateFilter configurationPeriodSingleUserMode = _$configurationPeriodSingleUserMode;
  @BuiltValueEnumConst(wireName: r'configuration.enable_exchange_rates')
  static const ConfigValueUpdateFilter configurationPeriodEnableExchangeRates = _$configurationPeriodEnableExchangeRates;
  @BuiltValueEnumConst(wireName: r'configuration.use_running_balance')
  static const ConfigValueUpdateFilter configurationPeriodUseRunningBalance = _$configurationPeriodUseRunningBalance;
  @BuiltValueEnumConst(wireName: r'configuration.enable_external_map')
  static const ConfigValueUpdateFilter configurationPeriodEnableExternalMap = _$configurationPeriodEnableExternalMap;
  @BuiltValueEnumConst(wireName: r'configuration.enable_external_rates')
  static const ConfigValueUpdateFilter configurationPeriodEnableExternalRates = _$configurationPeriodEnableExternalRates;
  @BuiltValueEnumConst(wireName: r'configuration.allow_webhooks')
  static const ConfigValueUpdateFilter configurationPeriodAllowWebhooks = _$configurationPeriodAllowWebhooks;
  @BuiltValueEnumConst(wireName: r'configuration.valid_url_protocols')
  static const ConfigValueUpdateFilter configurationPeriodValidUrlProtocols = _$configurationPeriodValidUrlProtocols;

  static Serializer<ConfigValueUpdateFilter> get serializer => _$configValueUpdateFilterSerializer;

  const ConfigValueUpdateFilter._(String name): super(name);

  static BuiltSet<ConfigValueUpdateFilter> get values => _$values;
  static ConfigValueUpdateFilter valueOf(String name) => _$valueOf(name);
}

/// Optionally, enum_class can generate a mixin to go with your enum for use
/// with Angular. It exposes your enum constants as getters. So, if you mix it
/// in to your Dart component class, the values become available to the
/// corresponding Angular template.
///
/// Trigger mixin generation by writing a line like this one next to your enum.
abstract class ConfigValueUpdateFilterMixin = Object with _$ConfigValueUpdateFilterMixin;

