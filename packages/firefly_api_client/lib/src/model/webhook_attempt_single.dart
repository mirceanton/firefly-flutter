//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:firefly_api_client/src/model/webhook_attempt_read.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'webhook_attempt_single.g.dart';

/// WebhookAttemptSingle
///
/// Properties:
/// * [data] 
@BuiltValue()
abstract class WebhookAttemptSingle implements Built<WebhookAttemptSingle, WebhookAttemptSingleBuilder> {
  @BuiltValueField(wireName: r'data')
  WebhookAttemptRead get data;

  WebhookAttemptSingle._();

  factory WebhookAttemptSingle([void updates(WebhookAttemptSingleBuilder b)]) = _$WebhookAttemptSingle;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(WebhookAttemptSingleBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<WebhookAttemptSingle> get serializer => _$WebhookAttemptSingleSerializer();
}

class _$WebhookAttemptSingleSerializer implements PrimitiveSerializer<WebhookAttemptSingle> {
  @override
  final Iterable<Type> types = const [WebhookAttemptSingle, _$WebhookAttemptSingle];

  @override
  final String wireName = r'WebhookAttemptSingle';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    WebhookAttemptSingle object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'data';
    yield serializers.serialize(
      object.data,
      specifiedType: const FullType(WebhookAttemptRead),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    WebhookAttemptSingle object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required WebhookAttemptSingleBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'data':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(WebhookAttemptRead),
          ) as WebhookAttemptRead;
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
  WebhookAttemptSingle deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = WebhookAttemptSingleBuilder();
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

