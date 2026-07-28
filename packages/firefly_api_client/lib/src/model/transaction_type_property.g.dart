// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transaction_type_property.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const TransactionTypeProperty _$withdrawal =
    const TransactionTypeProperty._('withdrawal');
const TransactionTypeProperty _$deposit =
    const TransactionTypeProperty._('deposit');
const TransactionTypeProperty _$transfer =
    const TransactionTypeProperty._('transfer');
const TransactionTypeProperty _$reconciliation =
    const TransactionTypeProperty._('reconciliation');
const TransactionTypeProperty _$openingBalance =
    const TransactionTypeProperty._('openingBalance');

TransactionTypeProperty _$valueOf(String name) {
  switch (name) {
    case 'withdrawal':
      return _$withdrawal;
    case 'deposit':
      return _$deposit;
    case 'transfer':
      return _$transfer;
    case 'reconciliation':
      return _$reconciliation;
    case 'openingBalance':
      return _$openingBalance;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<TransactionTypeProperty> _$values =
    BuiltSet<TransactionTypeProperty>(const <TransactionTypeProperty>[
  _$withdrawal,
  _$deposit,
  _$transfer,
  _$reconciliation,
  _$openingBalance,
]);

class _$TransactionTypePropertyMeta {
  const _$TransactionTypePropertyMeta();
  TransactionTypeProperty get withdrawal => _$withdrawal;
  TransactionTypeProperty get deposit => _$deposit;
  TransactionTypeProperty get transfer => _$transfer;
  TransactionTypeProperty get reconciliation => _$reconciliation;
  TransactionTypeProperty get openingBalance => _$openingBalance;
  TransactionTypeProperty valueOf(String name) => _$valueOf(name);
  BuiltSet<TransactionTypeProperty> get values => _$values;
}

abstract class _$TransactionTypePropertyMixin {
  // ignore: non_constant_identifier_names
  _$TransactionTypePropertyMeta get TransactionTypeProperty =>
      const _$TransactionTypePropertyMeta();
}

Serializer<TransactionTypeProperty> _$transactionTypePropertySerializer =
    _$TransactionTypePropertySerializer();

class _$TransactionTypePropertySerializer
    implements PrimitiveSerializer<TransactionTypeProperty> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'withdrawal': 'withdrawal',
    'deposit': 'deposit',
    'transfer': 'transfer',
    'reconciliation': 'reconciliation',
    'openingBalance': 'opening balance',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'withdrawal': 'withdrawal',
    'deposit': 'deposit',
    'transfer': 'transfer',
    'reconciliation': 'reconciliation',
    'opening balance': 'openingBalance',
  };

  @override
  final Iterable<Type> types = const <Type>[TransactionTypeProperty];
  @override
  final String wireName = 'TransactionTypeProperty';

  @override
  Object serialize(Serializers serializers, TransactionTypeProperty object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  TransactionTypeProperty deserialize(
          Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      TransactionTypeProperty.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
