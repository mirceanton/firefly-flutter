//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:firefly_api_client/src/model/object_group_read.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'object_group_single.g.dart';

/// ObjectGroupSingle
///
/// Properties:
/// * [data] 
@BuiltValue()
abstract class ObjectGroupSingle implements Built<ObjectGroupSingle, ObjectGroupSingleBuilder> {
  @BuiltValueField(wireName: r'data')
  ObjectGroupRead get data;

  ObjectGroupSingle._();

  factory ObjectGroupSingle([void updates(ObjectGroupSingleBuilder b)]) = _$ObjectGroupSingle;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ObjectGroupSingleBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ObjectGroupSingle> get serializer => _$ObjectGroupSingleSerializer();
}

class _$ObjectGroupSingleSerializer implements PrimitiveSerializer<ObjectGroupSingle> {
  @override
  final Iterable<Type> types = const [ObjectGroupSingle, _$ObjectGroupSingle];

  @override
  final String wireName = r'ObjectGroupSingle';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ObjectGroupSingle object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'data';
    yield serializers.serialize(
      object.data,
      specifiedType: const FullType(ObjectGroupRead),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    ObjectGroupSingle object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ObjectGroupSingleBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'data':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(ObjectGroupRead),
          ) as ObjectGroupRead;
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
  ObjectGroupSingle deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ObjectGroupSingleBuilder();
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

