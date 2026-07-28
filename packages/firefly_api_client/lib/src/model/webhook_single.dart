//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:firefly_api_client/src/model/webhook_read.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'webhook_single.g.dart';

/// WebhookSingle
///
/// Properties:
/// * [data] 
@BuiltValue()
abstract class WebhookSingle implements Built<WebhookSingle, WebhookSingleBuilder> {
  @BuiltValueField(wireName: r'data')
  WebhookRead get data;

  WebhookSingle._();

  factory WebhookSingle([void updates(WebhookSingleBuilder b)]) = _$WebhookSingle;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(WebhookSingleBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<WebhookSingle> get serializer => _$WebhookSingleSerializer();
}

class _$WebhookSingleSerializer implements PrimitiveSerializer<WebhookSingle> {
  @override
  final Iterable<Type> types = const [WebhookSingle, _$WebhookSingle];

  @override
  final String wireName = r'WebhookSingle';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    WebhookSingle object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'data';
    yield serializers.serialize(
      object.data,
      specifiedType: const FullType(WebhookRead),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    WebhookSingle object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required WebhookSingleBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'data':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(WebhookRead),
          ) as WebhookRead;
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
  WebhookSingle deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = WebhookSingleBuilder();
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

