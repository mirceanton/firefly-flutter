//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:firefly_api_client/src/model/webhook_attempt.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'webhook_attempt_read.g.dart';

/// WebhookAttemptRead
///
/// Properties:
/// * [type] - Immutable value
/// * [id] 
/// * [attributes] 
@BuiltValue()
abstract class WebhookAttemptRead implements Built<WebhookAttemptRead, WebhookAttemptReadBuilder> {
  /// Immutable value
  @BuiltValueField(wireName: r'type')
  String get type;

  @BuiltValueField(wireName: r'id')
  String get id;

  @BuiltValueField(wireName: r'attributes')
  WebhookAttempt get attributes;

  WebhookAttemptRead._();

  factory WebhookAttemptRead([void updates(WebhookAttemptReadBuilder b)]) = _$WebhookAttemptRead;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(WebhookAttemptReadBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<WebhookAttemptRead> get serializer => _$WebhookAttemptReadSerializer();
}

class _$WebhookAttemptReadSerializer implements PrimitiveSerializer<WebhookAttemptRead> {
  @override
  final Iterable<Type> types = const [WebhookAttemptRead, _$WebhookAttemptRead];

  @override
  final String wireName = r'WebhookAttemptRead';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    WebhookAttemptRead object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'type';
    yield serializers.serialize(
      object.type,
      specifiedType: const FullType(String),
    );
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(String),
    );
    yield r'attributes';
    yield serializers.serialize(
      object.attributes,
      specifiedType: const FullType(WebhookAttempt),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    WebhookAttemptRead object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required WebhookAttemptReadBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'type':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.type = valueDes;
          break;
        case r'id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.id = valueDes;
          break;
        case r'attributes':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(WebhookAttempt),
          ) as WebhookAttempt;
          result.attributes.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  WebhookAttemptRead deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = WebhookAttemptReadBuilder();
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

