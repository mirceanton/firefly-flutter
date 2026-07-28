//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'webhook_attempt.g.dart';

/// WebhookAttempt
///
/// Properties:
/// * [createdAt] 
/// * [updatedAt] 
/// * [webhookMessageId] - The ID of the webhook message this attempt belongs to.
/// * [statusCode] - The HTTP status code of the error, if any.
/// * [logs] - Internal log for this attempt. May contain sensitive user data.
/// * [response] - Webhook receiver response for this attempt, if any. May contain sensitive user data.
@BuiltValue()
abstract class WebhookAttempt implements Built<WebhookAttempt, WebhookAttemptBuilder> {
  @BuiltValueField(wireName: r'created_at')
  DateTime? get createdAt;

  @BuiltValueField(wireName: r'updated_at')
  DateTime? get updatedAt;

  /// The ID of the webhook message this attempt belongs to.
  @BuiltValueField(wireName: r'webhook_message_id')
  String? get webhookMessageId;

  /// The HTTP status code of the error, if any.
  @BuiltValueField(wireName: r'status_code')
  int? get statusCode;

  /// Internal log for this attempt. May contain sensitive user data.
  @BuiltValueField(wireName: r'logs')
  String? get logs;

  /// Webhook receiver response for this attempt, if any. May contain sensitive user data.
  @BuiltValueField(wireName: r'response')
  String? get response;

  WebhookAttempt._();

  factory WebhookAttempt([void updates(WebhookAttemptBuilder b)]) = _$WebhookAttempt;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(WebhookAttemptBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<WebhookAttempt> get serializer => _$WebhookAttemptSerializer();
}

class _$WebhookAttemptSerializer implements PrimitiveSerializer<WebhookAttempt> {
  @override
  final Iterable<Type> types = const [WebhookAttempt, _$WebhookAttempt];

  @override
  final String wireName = r'WebhookAttempt';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    WebhookAttempt object, {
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
    if (object.webhookMessageId != null) {
      yield r'webhook_message_id';
      yield serializers.serialize(
        object.webhookMessageId,
        specifiedType: const FullType(String),
      );
    }
    if (object.statusCode != null) {
      yield r'status_code';
      yield serializers.serialize(
        object.statusCode,
        specifiedType: const FullType.nullable(int),
      );
    }
    if (object.logs != null) {
      yield r'logs';
      yield serializers.serialize(
        object.logs,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.response != null) {
      yield r'response';
      yield serializers.serialize(
        object.response,
        specifiedType: const FullType.nullable(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    WebhookAttempt object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required WebhookAttemptBuilder result,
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
        case r'webhook_message_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.webhookMessageId = valueDes;
          break;
        case r'status_code':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.statusCode = valueDes;
          break;
        case r'logs':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.logs = valueDes;
          break;
        case r'response':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.response = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  WebhookAttempt deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = WebhookAttemptBuilder();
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

