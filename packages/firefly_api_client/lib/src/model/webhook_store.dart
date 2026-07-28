//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:firefly_api_client/src/model/webhook_response.dart';
import 'package:firefly_api_client/src/model/webhook_delivery.dart';
import 'package:firefly_api_client/src/model/webhook_trigger.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'webhook_store.g.dart';

/// WebhookStore
///
/// Properties:
/// * [active] - Boolean to indicate if the webhook is active
/// * [title] - A title for the webhook for easy recognition.
/// * [triggers] 
/// * [responses] 
/// * [deliveries] 
/// * [url] - The URL of the webhook. Has to start with `https`.
@BuiltValue()
abstract class WebhookStore implements Built<WebhookStore, WebhookStoreBuilder> {
  /// Boolean to indicate if the webhook is active
  @BuiltValueField(wireName: r'active')
  bool? get active;

  /// A title for the webhook for easy recognition.
  @BuiltValueField(wireName: r'title')
  String get title;

  @BuiltValueField(wireName: r'triggers')
  BuiltList<WebhookTrigger>? get triggers;

  @BuiltValueField(wireName: r'responses')
  BuiltList<WebhookResponse>? get responses;

  @BuiltValueField(wireName: r'deliveries')
  BuiltList<WebhookDelivery>? get deliveries;

  /// The URL of the webhook. Has to start with `https`.
  @BuiltValueField(wireName: r'url')
  String get url;

  WebhookStore._();

  factory WebhookStore([void updates(WebhookStoreBuilder b)]) = _$WebhookStore;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(WebhookStoreBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<WebhookStore> get serializer => _$WebhookStoreSerializer();
}

class _$WebhookStoreSerializer implements PrimitiveSerializer<WebhookStore> {
  @override
  final Iterable<Type> types = const [WebhookStore, _$WebhookStore];

  @override
  final String wireName = r'WebhookStore';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    WebhookStore object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.active != null) {
      yield r'active';
      yield serializers.serialize(
        object.active,
        specifiedType: const FullType(bool),
      );
    }
    yield r'title';
    yield serializers.serialize(
      object.title,
      specifiedType: const FullType(String),
    );
    if (object.triggers != null) {
      yield r'triggers';
      yield serializers.serialize(
        object.triggers,
        specifiedType: const FullType(BuiltList, [FullType(WebhookTrigger)]),
      );
    }
    if (object.responses != null) {
      yield r'responses';
      yield serializers.serialize(
        object.responses,
        specifiedType: const FullType(BuiltList, [FullType(WebhookResponse)]),
      );
    }
    if (object.deliveries != null) {
      yield r'deliveries';
      yield serializers.serialize(
        object.deliveries,
        specifiedType: const FullType(BuiltList, [FullType(WebhookDelivery)]),
      );
    }
    yield r'url';
    yield serializers.serialize(
      object.url,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    WebhookStore object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required WebhookStoreBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'active':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.active = valueDes;
          break;
        case r'title':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.title = valueDes;
          break;
        case r'triggers':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(WebhookTrigger)]),
          ) as BuiltList<WebhookTrigger>?;
          if (valueDes == null) continue;
          result.triggers.replace(valueDes);
          break;
        case r'responses':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(WebhookResponse)]),
          ) as BuiltList<WebhookResponse>?;
          if (valueDes == null) continue;
          result.responses.replace(valueDes);
          break;
        case r'deliveries':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(WebhookDelivery)]),
          ) as BuiltList<WebhookDelivery>?;
          if (valueDes == null) continue;
          result.deliveries.replace(valueDes);
          break;
        case r'url':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.url = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  WebhookStore deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = WebhookStoreBuilder();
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

