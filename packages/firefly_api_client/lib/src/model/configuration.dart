//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:firefly_api_client/src/model/config_value_filter.dart';
import 'package:firefly_api_client/src/model/polymorphic_property.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'configuration.g.dart';

/// Configuration
///
/// Properties:
/// * [title] 
/// * [value] 
/// * [editable] - If this config variable can be edited by the user
@BuiltValue()
abstract class Configuration implements Built<Configuration, ConfigurationBuilder> {
  @BuiltValueField(wireName: r'title')
  ConfigValueFilter get title;
  // enum titleEnum {  configuration.is_demo_site,  configuration.permission_update_check,  configuration.last_update_check,  configuration.single_user_mode,  firefly.version,  firefly.default_location,  firefly.account_to_transaction,  firefly.allowed_opposing_types,  firefly.accountRoles,  firefly.valid_liabilities,  firefly.interest_periods,  firefly.enable_external_map,  firefly.expected_source_types,  app.timezone,  firefly.bill_periods,  firefly.credit_card_types,  firefly.languages,  firefly.valid_view_ranges,  cer.enabled,  firefly.preselected_accounts,  firefly.rule-actions,  firefly.context-rule-actions,  search.operators,  webhook.triggers,  webhook.responses,  webhook.deliveries,  };

  @BuiltValueField(wireName: r'value')
  PolymorphicProperty get value;

  /// If this config variable can be edited by the user
  @BuiltValueField(wireName: r'editable')
  bool get editable;

  Configuration._();

  factory Configuration([void updates(ConfigurationBuilder b)]) = _$Configuration;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ConfigurationBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<Configuration> get serializer => _$ConfigurationSerializer();
}

class _$ConfigurationSerializer implements PrimitiveSerializer<Configuration> {
  @override
  final Iterable<Type> types = const [Configuration, _$Configuration];

  @override
  final String wireName = r'Configuration';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    Configuration object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'title';
    yield serializers.serialize(
      object.title,
      specifiedType: const FullType(ConfigValueFilter),
    );
    yield r'value';
    yield serializers.serialize(
      object.value,
      specifiedType: const FullType(PolymorphicProperty),
    );
    yield r'editable';
    yield serializers.serialize(
      object.editable,
      specifiedType: const FullType(bool),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    Configuration object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ConfigurationBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'title':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(ConfigValueFilter),
          ) as ConfigValueFilter;
          result.title = valueDes;
          break;
        case r'value':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(PolymorphicProperty),
          ) as PolymorphicProperty;
          result.value.replace(valueDes);
          break;
        case r'editable':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.editable = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  Configuration deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ConfigurationBuilder();
    final serializedList = (serialized as Iterable<Object?>).toList();
    final unhandled = <Object?>[];
    _deserializeProperties(
      serializers,
      serialized,
      specifiedType: specifiedType,
      serializedList: serializedList,
      unhandled: unhandled,
      result: result,
    );
    return result.build();
  }
}

