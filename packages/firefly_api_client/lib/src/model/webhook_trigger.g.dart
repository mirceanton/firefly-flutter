// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'webhook_trigger.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const WebhookTrigger _$ANY = const WebhookTrigger._('ANY');
const WebhookTrigger _$STORE_TRANSACTION =
    const WebhookTrigger._('STORE_TRANSACTION');
const WebhookTrigger _$UPDATE_TRANSACTION =
    const WebhookTrigger._('UPDATE_TRANSACTION');
const WebhookTrigger _$DESTROY_TRANSACTION =
    const WebhookTrigger._('DESTROY_TRANSACTION');
const WebhookTrigger _$STORE_BUDGET = const WebhookTrigger._('STORE_BUDGET');
const WebhookTrigger _$UPDATE_BUDGET = const WebhookTrigger._('UPDATE_BUDGET');
const WebhookTrigger _$DESTROY_BUDGET =
    const WebhookTrigger._('DESTROY_BUDGET');
const WebhookTrigger _$STORE_UPDATE_BUDGET_LIMIT =
    const WebhookTrigger._('STORE_UPDATE_BUDGET_LIMIT');

WebhookTrigger _$valueOf(String name) {
  switch (name) {
    case 'ANY':
      return _$ANY;
    case 'STORE_TRANSACTION':
      return _$STORE_TRANSACTION;
    case 'UPDATE_TRANSACTION':
      return _$UPDATE_TRANSACTION;
    case 'DESTROY_TRANSACTION':
      return _$DESTROY_TRANSACTION;
    case 'STORE_BUDGET':
      return _$STORE_BUDGET;
    case 'UPDATE_BUDGET':
      return _$UPDATE_BUDGET;
    case 'DESTROY_BUDGET':
      return _$DESTROY_BUDGET;
    case 'STORE_UPDATE_BUDGET_LIMIT':
      return _$STORE_UPDATE_BUDGET_LIMIT;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<WebhookTrigger> _$values =
    BuiltSet<WebhookTrigger>(const <WebhookTrigger>[
  _$ANY,
  _$STORE_TRANSACTION,
  _$UPDATE_TRANSACTION,
  _$DESTROY_TRANSACTION,
  _$STORE_BUDGET,
  _$UPDATE_BUDGET,
  _$DESTROY_BUDGET,
  _$STORE_UPDATE_BUDGET_LIMIT,
]);

class _$WebhookTriggerMeta {
  const _$WebhookTriggerMeta();
  WebhookTrigger get ANY => _$ANY;
  WebhookTrigger get STORE_TRANSACTION => _$STORE_TRANSACTION;
  WebhookTrigger get UPDATE_TRANSACTION => _$UPDATE_TRANSACTION;
  WebhookTrigger get DESTROY_TRANSACTION => _$DESTROY_TRANSACTION;
  WebhookTrigger get STORE_BUDGET => _$STORE_BUDGET;
  WebhookTrigger get UPDATE_BUDGET => _$UPDATE_BUDGET;
  WebhookTrigger get DESTROY_BUDGET => _$DESTROY_BUDGET;
  WebhookTrigger get STORE_UPDATE_BUDGET_LIMIT => _$STORE_UPDATE_BUDGET_LIMIT;
  WebhookTrigger valueOf(String name) => _$valueOf(name);
  BuiltSet<WebhookTrigger> get values => _$values;
}

abstract class _$WebhookTriggerMixin {
  // ignore: non_constant_identifier_names
  _$WebhookTriggerMeta get WebhookTrigger => const _$WebhookTriggerMeta();
}

Serializer<WebhookTrigger> _$webhookTriggerSerializer =
    _$WebhookTriggerSerializer();

class _$WebhookTriggerSerializer
    implements PrimitiveSerializer<WebhookTrigger> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'ANY': 'ANY',
    'STORE_TRANSACTION': 'STORE_TRANSACTION',
    'UPDATE_TRANSACTION': 'UPDATE_TRANSACTION',
    'DESTROY_TRANSACTION': 'DESTROY_TRANSACTION',
    'STORE_BUDGET': 'STORE_BUDGET',
    'UPDATE_BUDGET': 'UPDATE_BUDGET',
    'DESTROY_BUDGET': 'DESTROY_BUDGET',
    'STORE_UPDATE_BUDGET_LIMIT': 'STORE_UPDATE_BUDGET_LIMIT',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'ANY': 'ANY',
    'STORE_TRANSACTION': 'STORE_TRANSACTION',
    'UPDATE_TRANSACTION': 'UPDATE_TRANSACTION',
    'DESTROY_TRANSACTION': 'DESTROY_TRANSACTION',
    'STORE_BUDGET': 'STORE_BUDGET',
    'UPDATE_BUDGET': 'UPDATE_BUDGET',
    'DESTROY_BUDGET': 'DESTROY_BUDGET',
    'STORE_UPDATE_BUDGET_LIMIT': 'STORE_UPDATE_BUDGET_LIMIT',
  };

  @override
  final Iterable<Type> types = const <Type>[WebhookTrigger];
  @override
  final String wireName = 'WebhookTrigger';

  @override
  Object serialize(Serializers serializers, WebhookTrigger object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  WebhookTrigger deserialize(Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      WebhookTrigger.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
