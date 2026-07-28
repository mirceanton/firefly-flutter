//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:firefly_api_client/src/model/object_group.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'object_group_read.g.dart';

/// ObjectGroupRead
///
/// Properties:
/// * [type] - Immutable value
/// * [id] 
/// * [attributes] 
@BuiltValue()
abstract class ObjectGroupRead implements Built<ObjectGroupRead, ObjectGroupReadBuilder> {
  /// Immutable value
  @BuiltValueField(wireName: r'type')
  String get type;

  @BuiltValueField(wireName: r'id')
  String get id;

  @BuiltValueField(wireName: r'attributes')
  ObjectGroup get attributes;

  ObjectGroupRead._();

  factory ObjectGroupRead([void updates(ObjectGroupReadBuilder b)]) = _$ObjectGroupRead;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ObjectGroupReadBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ObjectGroupRead> get serializer => _$ObjectGroupReadSerializer();
}

class _$ObjectGroupReadSerializer implements PrimitiveSerializer<ObjectGroupRead> {
  @override
  final Iterable<Type> types = const [ObjectGroupRead, _$ObjectGroupRead];

  @override
  final String wireName = r'ObjectGroupRead';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ObjectGroupRead object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'type';
    yield serializers.serialize(
      object.type,
      specifiedType: const FullType(String),
    );
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(String),
    );
    yield r'attributes';
    yield serializers.serialize(
      object.attributes,
      specifiedType: const FullType(ObjectGroup),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    ObjectGroupRead object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ObjectGroupReadBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'type':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.type = valueDes;
          break;
        case r'id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.id = valueDes;
          break;
        case r'attributes':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(ObjectGroup),
          ) as ObjectGroup;
          result.attributes.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ObjectGroupRead deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ObjectGroupReadBuilder();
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

