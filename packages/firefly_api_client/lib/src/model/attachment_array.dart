//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:firefly_api_client/src/model/meta.dart';
import 'package:firefly_api_client/src/model/attachment_read.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'attachment_array.g.dart';

/// AttachmentArray
///
/// Properties:
/// * [data] 
/// * [meta] 
@BuiltValue()
abstract class AttachmentArray implements Built<AttachmentArray, AttachmentArrayBuilder> {
  @BuiltValueField(wireName: r'data')
  BuiltList<AttachmentRead> get data;

  @BuiltValueField(wireName: r'meta')
  Meta get meta;

  AttachmentArray._();

  factory AttachmentArray([void updates(AttachmentArrayBuilder b)]) = _$AttachmentArray;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(AttachmentArrayBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<AttachmentArray> get serializer => _$AttachmentArraySerializer();
}

class _$AttachmentArraySerializer implements PrimitiveSerializer<AttachmentArray> {
  @override
  final Iterable<Type> types = const [AttachmentArray, _$AttachmentArray];

  @override
  final String wireName = r'AttachmentArray';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    AttachmentArray object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'data';
    yield serializers.serialize(
      object.data,
      specifiedType: const FullType(BuiltList, [FullType(AttachmentRead)]),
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
    AttachmentArray object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required AttachmentArrayBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'data':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(AttachmentRead)]),
          ) as BuiltList<AttachmentRead>;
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
  AttachmentArray deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = AttachmentArrayBuilder();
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

