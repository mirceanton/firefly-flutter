//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:firefly_api_client/src/model/link_type_read.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'link_type_single.g.dart';

/// LinkTypeSingle
///
/// Properties:
/// * [data] 
@BuiltValue()
abstract class LinkTypeSingle implements Built<LinkTypeSingle, LinkTypeSingleBuilder> {
  @BuiltValueField(wireName: r'data')
  LinkTypeRead get data;

  LinkTypeSingle._();

  factory LinkTypeSingle([void updates(LinkTypeSingleBuilder b)]) = _$LinkTypeSingle;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(LinkTypeSingleBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<LinkTypeSingle> get serializer => _$LinkTypeSingleSerializer();
}

class _$LinkTypeSingleSerializer implements PrimitiveSerializer<LinkTypeSingle> {
  @override
  final Iterable<Type> types = const [LinkTypeSingle, _$LinkTypeSingle];

  @override
  final String wireName = r'LinkTypeSingle';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    LinkTypeSingle object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'data';
    yield serializers.serialize(
      object.data,
      specifiedType: const FullType(LinkTypeRead),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    LinkTypeSingle object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required LinkTypeSingleBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'data':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(LinkTypeRead),
          ) as LinkTypeRead;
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
  LinkTypeSingle deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = LinkTypeSingleBuilder();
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

