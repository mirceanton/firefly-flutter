//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:firefly_api_client/src/model/webhook_message_read.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'webhook_message_single.g.dart';

/// WebhookMessageSingle
///
/// Properties:
/// * [data] 
@BuiltValue()
abstract class WebhookMessageSingle implements Built<WebhookMessageSingle, WebhookMessageSingleBuilder> {
  @BuiltValueField(wireName: r'data')
  WebhookMessageRead get data;

  WebhookMessageSingle._();

  factory WebhookMessageSingle([void updates(WebhookMessageSingleBuilder b)]) = _$WebhookMessageSingle;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(WebhookMessageSingleBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<WebhookMessageSingle> get serializer => _$WebhookMessageSingleSerializer();
}

class _$WebhookMessageSingleSerializer implements PrimitiveSerializer<WebhookMessageSingle> {
  @override
  final Iterable<Type> types = const [WebhookMessageSingle, _$WebhookMessageSingle];

  @override
  final String wireName = r'WebhookMessageSingle';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    WebhookMessageSingle object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'data';
    yield serializers.serialize(
      object.data,
      specifiedType: const FullType(WebhookMessageRead),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    WebhookMessageSingle object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required WebhookMessageSingleBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'data':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(WebhookMessageRead),
          ) as WebhookMessageRead;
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
  WebhookMessageSingle deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = WebhookMessageSingleBuilder();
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

