//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:firefly_api_client/src/model/meta.dart';
import 'package:firefly_api_client/src/model/object_group_read.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'object_group_array.g.dart';

/// ObjectGroupArray
///
/// Properties:
/// * [data] 
/// * [meta] 
@BuiltValue()
abstract class ObjectGroupArray implements Built<ObjectGroupArray, ObjectGroupArrayBuilder> {
  @BuiltValueField(wireName: r'data')
  BuiltList<ObjectGroupRead> get data;

  @BuiltValueField(wireName: r'meta')
  Meta get meta;

  ObjectGroupArray._();

  factory ObjectGroupArray([void updates(ObjectGroupArrayBuilder b)]) = _$ObjectGroupArray;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ObjectGroupArrayBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ObjectGroupArray> get serializer => _$ObjectGroupArraySerializer();
}

class _$ObjectGroupArraySerializer implements PrimitiveSerializer<ObjectGroupArray> {
  @override
  final Iterable<Type> types = const [ObjectGroupArray, _$ObjectGroupArray];

  @override
  final String wireName = r'ObjectGroupArray';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ObjectGroupArray object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'data';
    yield serializers.serialize(
      object.data,
      specifiedType: const FullType(BuiltList, [FullType(ObjectGroupRead)]),
    );
    yield r'meta';
    yield serializers.serialize(
      object.meta,
      specifiedType: const FullType(Meta),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    ObjectGroupArray object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ObjectGroupArrayBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'data':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(ObjectGroupRead)]),
          ) as BuiltList<ObjectGroupRead>;
          result.data.replace(valueDes);
          break;
        case r'meta':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(Meta),
          ) as Meta;
          result.meta.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ObjectGroupArray deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ObjectGroupArrayBuilder();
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

