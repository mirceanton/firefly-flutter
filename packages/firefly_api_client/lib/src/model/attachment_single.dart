//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:firefly_api_client/src/model/attachment_read.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'attachment_single.g.dart';

/// AttachmentSingle
///
/// Properties:
/// * [data] 
@BuiltValue()
abstract class AttachmentSingle implements Built<AttachmentSingle, AttachmentSingleBuilder> {
  @BuiltValueField(wireName: r'data')
  AttachmentRead get data;

  AttachmentSingle._();

  factory AttachmentSingle([void updates(AttachmentSingleBuilder b)]) = _$AttachmentSingle;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(AttachmentSingleBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<AttachmentSingle> get serializer => _$AttachmentSingleSerializer();
}

class _$AttachmentSingleSerializer implements PrimitiveSerializer<AttachmentSingle> {
  @override
  final Iterable<Type> types = const [AttachmentSingle, _$AttachmentSingle];

  @override
  final String wireName = r'AttachmentSingle';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    AttachmentSingle object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'data';
    yield serializers.serialize(
      object.data,
      specifiedType: const FullType(AttachmentRead),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    AttachmentSingle object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required AttachmentSingleBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'data':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(AttachmentRead),
          ) as AttachmentRead;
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
  AttachmentSingle deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = AttachmentSingleBuilder();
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

