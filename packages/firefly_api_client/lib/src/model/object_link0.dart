//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'object_link0.g.dart';

/// ObjectLink0
///
/// Properties:
/// * [rel] 
/// * [uri] 
@BuiltValue()
abstract class ObjectLink0 implements Built<ObjectLink0, ObjectLink0Builder> {
  @BuiltValueField(wireName: r'rel')
  String? get rel;

  @BuiltValueField(wireName: r'uri')
  String? get uri;

  ObjectLink0._();

  factory ObjectLink0([void updates(ObjectLink0Builder b)]) = _$ObjectLink0;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ObjectLink0Builder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ObjectLink0> get serializer => _$ObjectLink0Serializer();
}

class _$ObjectLink0Serializer implements PrimitiveSerializer<ObjectLink0> {
  @override
  final Iterable<Type> types = const [ObjectLink0, _$ObjectLink0];

  @override
  final String wireName = r'ObjectLink0';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ObjectLink0 object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.rel != null) {
      yield r'rel';
      yield serializers.serialize(
        object.rel,
        specifiedType: const FullType(String),
      );
    }
    if (object.uri != null) {
      yield r'uri';
      yield serializers.serialize(
        object.uri,
        specifiedType: const FullType(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    ObjectLink0 object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ObjectLink0Builder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'rel':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.rel = valueDes;
          break;
        case r'uri':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.uri = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ObjectLink0 deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ObjectLink0Builder();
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

