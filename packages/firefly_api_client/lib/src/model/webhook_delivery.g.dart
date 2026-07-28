// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'webhook_delivery.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const WebhookDelivery _$JSON = const WebhookDelivery._('JSON');

WebhookDelivery _$valueOf(String name) {
  switch (name) {
    case 'JSON':
      return _$JSON;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<WebhookDelivery> _$values =
    BuiltSet<WebhookDelivery>(const <WebhookDelivery>[
  _$JSON,
]);

class _$WebhookDeliveryMeta {
  const _$WebhookDeliveryMeta();
  WebhookDelivery get JSON => _$JSON;
  WebhookDelivery valueOf(String name) => _$valueOf(name);
  BuiltSet<WebhookDelivery> get values => _$values;
}

abstract class _$WebhookDeliveryMixin {
  // ignore: non_constant_identifier_names
  _$WebhookDeliveryMeta get WebhookDelivery => const _$WebhookDeliveryMeta();
}

Serializer<WebhookDelivery> _$webhookDeliverySerializer =
    _$WebhookDeliverySerializer();

class _$WebhookDeliverySerializer
    implements PrimitiveSerializer<WebhookDelivery> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'JSON': 'JSON',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'JSON': 'JSON',
  };

  @override
  final Iterable<Type> types = const <Type>[WebhookDelivery];
  @override
  final String wireName = 'WebhookDelivery';

  @override
  Object serialize(Serializers serializers, WebhookDelivery object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  WebhookDelivery deserialize(Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      WebhookDelivery.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
