//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:firefly_api_client/src/model/object_link0.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'object_link.g.dart';

/// ObjectLink
///
/// Properties:
/// * [self] 
/// * [n0] 
@BuiltValue()
abstract class ObjectLink implements Built<ObjectLink, ObjectLinkBuilder> {
  @BuiltValueField(wireName: r'self')
  String? get self;

  @BuiltValueField(wireName: r'0')
  ObjectLink0? get n0;

  ObjectLink._();

  factory ObjectLink([void updates(ObjectLinkBuilder b)]) = _$ObjectLink;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ObjectLinkBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ObjectLink> get serializer => _$ObjectLinkSerializer();
}

class _$ObjectLinkSerializer implements PrimitiveSerializer<ObjectLink> {
  @override
  final Iterable<Type> types = const [ObjectLink, _$ObjectLink];

  @override
  final String wireName = r'ObjectLink';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ObjectLink object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.self != null) {
      yield r'self';
      yield serializers.serialize(
        object.self,
        specifiedType: const FullType(String),
      );
    }
    if (object.n0 != null) {
      yield r'0';
      yield serializers.serialize(
        object.n0,
        specifiedType: const FullType(ObjectLink0),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    ObjectLink object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ObjectLinkBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'self':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.self = valueDes;
          break;
        case r'0':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(ObjectLink0),
          ) as ObjectLink0?;
          if (valueDes == null) continue;
          result.n0.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ObjectLink deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ObjectLinkBuilder();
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

