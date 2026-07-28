//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:firefly_api_client/src/model/polymorphic_property.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'configuration_update.g.dart';

/// ConfigurationUpdate
///
/// Properties:
/// * [value] 
@BuiltValue()
abstract class ConfigurationUpdate implements Built<ConfigurationUpdate, ConfigurationUpdateBuilder> {
  @BuiltValueField(wireName: r'value')
  PolymorphicProperty get value;

  ConfigurationUpdate._();

  factory ConfigurationUpdate([void updates(ConfigurationUpdateBuilder b)]) = _$ConfigurationUpdate;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ConfigurationUpdateBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ConfigurationUpdate> get serializer => _$ConfigurationUpdateSerializer();
}

class _$ConfigurationUpdateSerializer implements PrimitiveSerializer<ConfigurationUpdate> {
  @override
  final Iterable<Type> types = const [ConfigurationUpdate, _$ConfigurationUpdate];

  @override
  final String wireName = r'ConfigurationUpdate';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ConfigurationUpdate object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'value';
    yield serializers.serialize(
      object.value,
      specifiedType: const FullType(PolymorphicProperty),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    ConfigurationUpdate object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ConfigurationUpdateBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'value':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(PolymorphicProperty),
          ) as PolymorphicProperty;
          result.value.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ConfigurationUpdate deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ConfigurationUpdateBuilder();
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

