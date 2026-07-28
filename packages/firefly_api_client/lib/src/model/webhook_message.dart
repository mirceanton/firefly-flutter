//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'webhook_message.g.dart';

/// WebhookMessage
///
/// Properties:
/// * [createdAt] 
/// * [updatedAt] 
/// * [sent] - If this message is sent yet.
/// * [errored] - If this message has errored out.
/// * [webhookId] - The ID of the webhook this message belongs to.
/// * [uuid] - Long UUID string for identification of this webhook message.
/// * [message] - The actual message that is sent or will be sent as JSON string.
@BuiltValue()
abstract class WebhookMessage implements Built<WebhookMessage, WebhookMessageBuilder> {
  @BuiltValueField(wireName: r'created_at')
  DateTime? get createdAt;

  @BuiltValueField(wireName: r'updated_at')
  DateTime? get updatedAt;

  /// If this message is sent yet.
  @BuiltValueField(wireName: r'sent')
  bool? get sent;

  /// If this message has errored out.
  @BuiltValueField(wireName: r'errored')
  bool? get errored;

  /// The ID of the webhook this message belongs to.
  @BuiltValueField(wireName: r'webhook_id')
  String? get webhookId;

  /// Long UUID string for identification of this webhook message.
  @BuiltValueField(wireName: r'uuid')
  String? get uuid;

  /// The actual message that is sent or will be sent as JSON string.
  @BuiltValueField(wireName: r'message')
  String? get message;

  WebhookMessage._();

  factory WebhookMessage([void updates(WebhookMessageBuilder b)]) = _$WebhookMessage;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(WebhookMessageBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<WebhookMessage> get serializer => _$WebhookMessageSerializer();
}

class _$WebhookMessageSerializer implements PrimitiveSerializer<WebhookMessage> {
  @override
  final Iterable<Type> types = const [WebhookMessage, _$WebhookMessage];

  @override
  final String wireName = r'WebhookMessage';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    WebhookMessage object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.createdAt != null) {
      yield r'created_at';
      yield serializers.serialize(
        object.createdAt,
        specifiedType: const FullType(DateTime),
      );
    }
    if (object.updatedAt != null) {
      yield r'updated_at';
      yield serializers.serialize(
        object.updatedAt,
        specifiedType: const FullType(DateTime),
      );
    }
    if (object.sent != null) {
      yield r'sent';
      yield serializers.serialize(
        object.sent,
        specifiedType: const FullType(bool),
      );
    }
    if (object.errored != null) {
      yield r'errored';
      yield serializers.serialize(
        object.errored,
        specifiedType: const FullType(bool),
      );
    }
    if (object.webhookId != null) {
      yield r'webhook_id';
      yield serializers.serialize(
        object.webhookId,
        specifiedType: const FullType(String),
      );
    }
    if (object.uuid != null) {
      yield r'uuid';
      yield serializers.serialize(
        object.uuid,
        specifiedType: const FullType(String),
      );
    }
    if (object.message != null) {
      yield r'message';
      yield serializers.serialize(
        object.message,
        specifiedType: const FullType.nullable(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    WebhookMessage object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required WebhookMessageBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'created_at':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DateTime),
          ) as DateTime?;
          if (valueDes == null) continue;
          result.createdAt = valueDes;
          break;
        case r'updated_at':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DateTime),
          ) as DateTime?;
          if (valueDes == null) continue;
          result.updatedAt = valueDes;
          break;
        case r'sent':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.sent = valueDes;
          break;
        case r'errored':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.errored = valueDes;
          break;
        case r'webhook_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.webhookId = valueDes;
          break;
        case r'uuid':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.uuid = valueDes;
          break;
        case r'message':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.message = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  WebhookMessage deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = WebhookMessageBuilder();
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

