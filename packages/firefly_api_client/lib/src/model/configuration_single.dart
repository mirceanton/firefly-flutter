//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:firefly_api_client/src/model/configuration.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'configuration_single.g.dart';

/// ConfigurationSingle
///
/// Properties:
/// * [data] 
@BuiltValue()
abstract class ConfigurationSingle implements Built<ConfigurationSingle, ConfigurationSingleBuilder> {
  @BuiltValueField(wireName: r'data')
  Configuration get data;

  ConfigurationSingle._();

  factory ConfigurationSingle([void updates(ConfigurationSingleBuilder b)]) = _$ConfigurationSingle;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ConfigurationSingleBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ConfigurationSingle> get serializer => _$ConfigurationSingleSerializer();
}

class _$ConfigurationSingleSerializer implements PrimitiveSerializer<ConfigurationSingle> {
  @override
  final Iterable<Type> types = const [ConfigurationSingle, _$ConfigurationSingle];

  @override
  final String wireName = r'ConfigurationSingle';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ConfigurationSingle object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'data';
    yield serializers.serialize(
      object.data,
      specifiedType: const FullType(Configuration),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    ConfigurationSingle object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ConfigurationSingleBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'data':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(Configuration),
          ) as Configuration;
          result.data.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ConfigurationSingle deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ConfigurationSingleBuilder();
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

