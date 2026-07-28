//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:firefly_api_client/src/model/webhook_message.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'webhook_message_read.g.dart';

/// WebhookMessageRead
///
/// Properties:
/// * [type] - Immutable value
/// * [id] 
/// * [attributes] 
@BuiltValue()
abstract class WebhookMessageRead implements Built<WebhookMessageRead, WebhookMessageReadBuilder> {
  /// Immutable value
  @BuiltValueField(wireName: r'type')
  String get type;

  @BuiltValueField(wireName: r'id')
  String get id;

  @BuiltValueField(wireName: r'attributes')
  WebhookMessage get attributes;

  WebhookMessageRead._();

  factory WebhookMessageRead([void updates(WebhookMessageReadBuilder b)]) = _$WebhookMessageRead;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(WebhookMessageReadBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<WebhookMessageRead> get serializer => _$WebhookMessageReadSerializer();
}

class _$WebhookMessageReadSerializer implements PrimitiveSerializer<WebhookMessageRead> {
  @override
  final Iterable<Type> types = const [WebhookMessageRead, _$WebhookMessageRead];

  @override
  final String wireName = r'WebhookMessageRead';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    WebhookMessageRead object, {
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
      specifiedType: const FullType(WebhookMessage),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    WebhookMessageRead object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required WebhookMessageReadBuilder result,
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
            specifiedType: const FullType(WebhookMessage),
          ) as WebhookMessage;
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
  WebhookMessageRead deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = WebhookMessageReadBuilder();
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

