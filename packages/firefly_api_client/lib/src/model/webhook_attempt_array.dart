//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:firefly_api_client/src/model/webhook_attempt_read.dart';
import 'package:built_collection/built_collection.dart';
import 'package:firefly_api_client/src/model/meta.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'webhook_attempt_array.g.dart';

/// WebhookAttemptArray
///
/// Properties:
/// * [data] 
/// * [meta] 
@BuiltValue()
abstract class WebhookAttemptArray implements Built<WebhookAttemptArray, WebhookAttemptArrayBuilder> {
  @BuiltValueField(wireName: r'data')
  BuiltList<WebhookAttemptRead> get data;

  @BuiltValueField(wireName: r'meta')
  Meta get meta;

  WebhookAttemptArray._();

  factory WebhookAttemptArray([void updates(WebhookAttemptArrayBuilder b)]) = _$WebhookAttemptArray;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(WebhookAttemptArrayBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<WebhookAttemptArray> get serializer => _$WebhookAttemptArraySerializer();
}

class _$WebhookAttemptArraySerializer implements PrimitiveSerializer<WebhookAttemptArray> {
  @override
  final Iterable<Type> types = const [WebhookAttemptArray, _$WebhookAttemptArray];

  @override
  final String wireName = r'WebhookAttemptArray';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    WebhookAttemptArray object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'data';
    yield serializers.serialize(
      object.data,
      specifiedType: const FullType(BuiltList, [FullType(WebhookAttemptRead)]),
    );
    yield r'meta';
    yield serializers.serialize(
      object.meta,
      specifiedType: const FullType(Meta),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    WebhookAttemptArray object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required WebhookAttemptArrayBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'data':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(WebhookAttemptRead)]),
          ) as BuiltList<WebhookAttemptRead>;
          result.data.replace(valueDes);
          break;
        case r'meta':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(Meta),
          ) as Meta;
          result.meta.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  WebhookAttemptArray deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = WebhookAttemptArrayBuilder();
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

