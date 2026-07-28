//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:firefly_api_client/src/model/tag_read.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'tag_single.g.dart';

/// TagSingle
///
/// Properties:
/// * [data] 
@BuiltValue()
abstract class TagSingle implements Built<TagSingle, TagSingleBuilder> {
  @BuiltValueField(wireName: r'data')
  TagRead get data;

  TagSingle._();

  factory TagSingle([void updates(TagSingleBuilder b)]) = _$TagSingle;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(TagSingleBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<TagSingle> get serializer => _$TagSingleSerializer();
}

class _$TagSingleSerializer implements PrimitiveSerializer<TagSingle> {
  @override
  final Iterable<Type> types = const [TagSingle, _$TagSingle];

  @override
  final String wireName = r'TagSingle';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    TagSingle object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'data';
    yield serializers.serialize(
      object.data,
      specifiedType: const FullType(TagRead),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    TagSingle object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required TagSingleBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'data':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(TagRead),
          ) as TagRead;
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
  TagSingle deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = TagSingleBuilder();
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

