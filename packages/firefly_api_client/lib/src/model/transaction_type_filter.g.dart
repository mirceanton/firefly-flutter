// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transaction_type_filter.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const TransactionTypeFilter _$all = const TransactionTypeFilter._('all');
const TransactionTypeFilter _$withdrawal =
    const TransactionTypeFilter._('withdrawal');
const TransactionTypeFilter _$withdrawals =
    const TransactionTypeFilter._('withdrawals');
const TransactionTypeFilter _$expense =
    const TransactionTypeFilter._('expense');
const TransactionTypeFilter _$deposit =
    const TransactionTypeFilter._('deposit');
const TransactionTypeFilter _$deposits =
    const TransactionTypeFilter._('deposits');
const TransactionTypeFilter _$income = const TransactionTypeFilter._('income');
const TransactionTypeFilter _$transfer =
    const TransactionTypeFilter._('transfer');
const TransactionTypeFilter _$transfers =
    const TransactionTypeFilter._('transfers');
const TransactionTypeFilter _$openingBalance =
    const TransactionTypeFilter._('openingBalance');
const TransactionTypeFilter _$reconciliation =
    const TransactionTypeFilter._('reconciliation');
const TransactionTypeFilter _$special =
    const TransactionTypeFilter._('special');
const TransactionTypeFilter _$specials =
    const TransactionTypeFilter._('specials');
const TransactionTypeFilter _$default_ =
    const TransactionTypeFilter._('default_');

TransactionTypeFilter _$valueOf(String name) {
  switch (name) {
    case 'all':
      return _$all;
    case 'withdrawal':
      return _$withdrawal;
    case 'withdrawals':
      return _$withdrawals;
    case 'expense':
      return _$expense;
    case 'deposit':
      return _$deposit;
    case 'deposits':
      return _$deposits;
    case 'income':
      return _$income;
    case 'transfer':
      return _$transfer;
    case 'transfers':
      return _$transfers;
    case 'openingBalance':
      return _$openingBalance;
    case 'reconciliation':
      return _$reconciliation;
    case 'special':
      return _$special;
    case 'specials':
      return _$specials;
    case 'default_':
      return _$default_;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<TransactionTypeFilter> _$values =
    BuiltSet<TransactionTypeFilter>(const <TransactionTypeFilter>[
  _$all,
  _$withdrawal,
  _$withdrawals,
  _$expense,
  _$deposit,
  _$deposits,
  _$income,
  _$transfer,
  _$transfers,
  _$openingBalance,
  _$reconciliation,
  _$special,
  _$specials,
  _$default_,
]);

class _$TransactionTypeFilterMeta {
  const _$TransactionTypeFilterMeta();
  TransactionTypeFilter get all => _$all;
  TransactionTypeFilter get withdrawal => _$withdrawal;
  TransactionTypeFilter get withdrawals => _$withdrawals;
  TransactionTypeFilter get expense => _$expense;
  TransactionTypeFilter get deposit => _$deposit;
  TransactionTypeFilter get deposits => _$deposits;
  TransactionTypeFilter get income => _$income;
  TransactionTypeFilter get transfer => _$transfer;
  TransactionTypeFilter get transfers => _$transfers;
  TransactionTypeFilter get openingBalance => _$openingBalance;
  TransactionTypeFilter get reconciliation => _$reconciliation;
  TransactionTypeFilter get special => _$special;
  TransactionTypeFilter get specials => _$specials;
  TransactionTypeFilter get default_ => _$default_;
  TransactionTypeFilter valueOf(String name) => _$valueOf(name);
  BuiltSet<TransactionTypeFilter> get values => _$values;
}

abstract class _$TransactionTypeFilterMixin {
  // ignore: non_constant_identifier_names
  _$TransactionTypeFilterMeta get TransactionTypeFilter =>
      const _$TransactionTypeFilterMeta();
}

Serializer<TransactionTypeFilter> _$transactionTypeFilterSerializer =
    _$TransactionTypeFilterSerializer();

class _$TransactionTypeFilterSerializer
    implements PrimitiveSerializer<TransactionTypeFilter> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'all': 'all',
    'withdrawal': 'withdrawal',
    'withdrawals': 'withdrawals',
    'expense': 'expense',
    'deposit': 'deposit',
    'deposits': 'deposits',
    'income': 'income',
    'transfer': 'transfer',
    'transfers': 'transfers',
    'openingBalance': 'opening_balance',
    'reconciliation': 'reconciliation',
    'special': 'special',
    'specials': 'specials',
    'default_': 'default',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'all': 'all',
    'withdrawal': 'withdrawal',
    'withdrawals': 'withdrawals',
    'expense': 'expense',
    'deposit': 'deposit',
    'deposits': 'deposits',
    'income': 'income',
    'transfer': 'transfer',
    'transfers': 'transfers',
    'opening_balance': 'openingBalance',
    'reconciliation': 'reconciliation',
    'special': 'special',
    'specials': 'specials',
    'default': 'default_',
  };

  @override
  final Iterable<Type> types = const <Type>[TransactionTypeFilter];
  @override
  final String wireName = 'TransactionTypeFilter';

  @override
  Object serialize(Serializers serializers, TransactionTypeFilter object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  TransactionTypeFilter deserialize(Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      TransactionTypeFilter.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
