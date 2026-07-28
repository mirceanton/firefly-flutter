// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'webhook_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const WebhookResponse _$TRANSACTIONS = const WebhookResponse._('TRANSACTIONS');
const WebhookResponse _$ACCOUNTS = const WebhookResponse._('ACCOUNTS');
const WebhookResponse _$BUDGET = const WebhookResponse._('BUDGET');
const WebhookResponse _$RELEVANT = const WebhookResponse._('RELEVANT');
const WebhookResponse _$NONE = const WebhookResponse._('NONE');

WebhookResponse _$valueOf(String name) {
  switch (name) {
    case 'TRANSACTIONS':
      return _$TRANSACTIONS;
    case 'ACCOUNTS':
      return _$ACCOUNTS;
    case 'BUDGET':
      return _$BUDGET;
    case 'RELEVANT':
      return _$RELEVANT;
    case 'NONE':
      return _$NONE;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<WebhookResponse> _$values =
    BuiltSet<WebhookResponse>(const <WebhookResponse>[
  _$TRANSACTIONS,
  _$ACCOUNTS,
  _$BUDGET,
  _$RELEVANT,
  _$NONE,
]);

class _$WebhookResponseMeta {
  const _$WebhookResponseMeta();
  WebhookResponse get TRANSACTIONS => _$TRANSACTIONS;
  WebhookResponse get ACCOUNTS => _$ACCOUNTS;
  WebhookResponse get BUDGET => _$BUDGET;
  WebhookResponse get RELEVANT => _$RELEVANT;
  WebhookResponse get NONE => _$NONE;
  WebhookResponse valueOf(String name) => _$valueOf(name);
  BuiltSet<WebhookResponse> get values => _$values;
}

abstract class _$WebhookResponseMixin {
  // ignore: non_constant_identifier_names
  _$WebhookResponseMeta get WebhookResponse => const _$WebhookResponseMeta();
}

Serializer<WebhookResponse> _$webhookResponseSerializer =
    _$WebhookResponseSerializer();

class _$WebhookResponseSerializer
    implements PrimitiveSerializer<WebhookResponse> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'TRANSACTIONS': 'TRANSACTIONS',
    'ACCOUNTS': 'ACCOUNTS',
    'BUDGET': 'BUDGET',
    'RELEVANT': 'RELEVANT',
    'NONE': 'NONE',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'TRANSACTIONS': 'TRANSACTIONS',
    'ACCOUNTS': 'ACCOUNTS',
    'BUDGET': 'BUDGET',
    'RELEVANT': 'RELEVANT',
    'NONE': 'NONE',
  };

  @override
  final Iterable<Type> types = const <Type>[WebhookResponse];
  @override
  final String wireName = 'WebhookResponse';

  @override
  Object serialize(Serializers serializers, WebhookResponse object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  WebhookResponse deserialize(Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      WebhookResponse.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
