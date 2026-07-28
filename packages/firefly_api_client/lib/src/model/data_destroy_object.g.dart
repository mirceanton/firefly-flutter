// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'data_destroy_object.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const DataDestroyObject _$notAssetsLiabilities =
    const DataDestroyObject._('notAssetsLiabilities');
const DataDestroyObject _$budgets = const DataDestroyObject._('budgets');
const DataDestroyObject _$bills = const DataDestroyObject._('bills');
const DataDestroyObject _$piggyBanks = const DataDestroyObject._('piggyBanks');
const DataDestroyObject _$rules = const DataDestroyObject._('rules');
const DataDestroyObject _$recurring = const DataDestroyObject._('recurring');
const DataDestroyObject _$categories = const DataDestroyObject._('categories');
const DataDestroyObject _$tags = const DataDestroyObject._('tags');
const DataDestroyObject _$objectGroups =
    const DataDestroyObject._('objectGroups');
const DataDestroyObject _$accounts = const DataDestroyObject._('accounts');
const DataDestroyObject _$assetAccounts =
    const DataDestroyObject._('assetAccounts');
const DataDestroyObject _$expenseAccounts =
    const DataDestroyObject._('expenseAccounts');
const DataDestroyObject _$revenueAccounts =
    const DataDestroyObject._('revenueAccounts');
const DataDestroyObject _$liabilities =
    const DataDestroyObject._('liabilities');
const DataDestroyObject _$transactions =
    const DataDestroyObject._('transactions');
const DataDestroyObject _$withdrawals =
    const DataDestroyObject._('withdrawals');
const DataDestroyObject _$deposits = const DataDestroyObject._('deposits');
const DataDestroyObject _$transfers = const DataDestroyObject._('transfers');

DataDestroyObject _$valueOf(String name) {
  switch (name) {
    case 'notAssetsLiabilities':
      return _$notAssetsLiabilities;
    case 'budgets':
      return _$budgets;
    case 'bills':
      return _$bills;
    case 'piggyBanks':
      return _$piggyBanks;
    case 'rules':
      return _$rules;
    case 'recurring':
      return _$recurring;
    case 'categories':
      return _$categories;
    case 'tags':
      return _$tags;
    case 'objectGroups':
      return _$objectGroups;
    case 'accounts':
      return _$accounts;
    case 'assetAccounts':
      return _$assetAccounts;
    case 'expenseAccounts':
      return _$expenseAccounts;
    case 'revenueAccounts':
      return _$revenueAccounts;
    case 'liabilities':
      return _$liabilities;
    case 'transactions':
      return _$transactions;
    case 'withdrawals':
      return _$withdrawals;
    case 'deposits':
      return _$deposits;
    case 'transfers':
      return _$transfers;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<DataDestroyObject> _$values =
    BuiltSet<DataDestroyObject>(const <DataDestroyObject>[
  _$notAssetsLiabilities,
  _$budgets,
  _$bills,
  _$piggyBanks,
  _$rules,
  _$recurring,
  _$categories,
  _$tags,
  _$objectGroups,
  _$accounts,
  _$assetAccounts,
  _$expenseAccounts,
  _$revenueAccounts,
  _$liabilities,
  _$transactions,
  _$withdrawals,
  _$deposits,
  _$transfers,
]);

class _$DataDestroyObjectMeta {
  const _$DataDestroyObjectMeta();
  DataDestroyObject get notAssetsLiabilities => _$notAssetsLiabilities;
  DataDestroyObject get budgets => _$budgets;
  DataDestroyObject get bills => _$bills;
  DataDestroyObject get piggyBanks => _$piggyBanks;
  DataDestroyObject get rules => _$rules;
  DataDestroyObject get recurring => _$recurring;
  DataDestroyObject get categories => _$categories;
  DataDestroyObject get tags => _$tags;
  DataDestroyObject get objectGroups => _$objectGroups;
  DataDestroyObject get accounts => _$accounts;
  DataDestroyObject get assetAccounts => _$assetAccounts;
  DataDestroyObject get expenseAccounts => _$expenseAccounts;
  DataDestroyObject get revenueAccounts => _$revenueAccounts;
  DataDestroyObject get liabilities => _$liabilities;
  DataDestroyObject get transactions => _$transactions;
  DataDestroyObject get withdrawals => _$withdrawals;
  DataDestroyObject get deposits => _$deposits;
  DataDestroyObject get transfers => _$transfers;
  DataDestroyObject valueOf(String name) => _$valueOf(name);
  BuiltSet<DataDestroyObject> get values => _$values;
}

abstract class _$DataDestroyObjectMixin {
  // ignore: non_constant_identifier_names
  _$DataDestroyObjectMeta get DataDestroyObject =>
      const _$DataDestroyObjectMeta();
}

Serializer<DataDestroyObject> _$dataDestroyObjectSerializer =
    _$DataDestroyObjectSerializer();

class _$DataDestroyObjectSerializer
    implements PrimitiveSerializer<DataDestroyObject> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'notAssetsLiabilities': 'not_assets_liabilities',
    'budgets': 'budgets',
    'bills': 'bills',
    'piggyBanks': 'piggy_banks',
    'rules': 'rules',
    'recurring': 'recurring',
    'categories': 'categories',
    'tags': 'tags',
    'objectGroups': 'object_groups',
    'accounts': 'accounts',
    'assetAccounts': 'asset_accounts',
    'expenseAccounts': 'expense_accounts',
    'revenueAccounts': 'revenue_accounts',
    'liabilities': 'liabilities',
    'transactions': 'transactions',
    'withdrawals': 'withdrawals',
    'deposits': 'deposits',
    'transfers': 'transfers',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'not_assets_liabilities': 'notAssetsLiabilities',
    'budgets': 'budgets',
    'bills': 'bills',
    'piggy_banks': 'piggyBanks',
    'rules': 'rules',
    'recurring': 'recurring',
    'categories': 'categories',
    'tags': 'tags',
    'object_groups': 'objectGroups',
    'accounts': 'accounts',
    'asset_accounts': 'assetAccounts',
    'expense_accounts': 'expenseAccounts',
    'revenue_accounts': 'revenueAccounts',
    'liabilities': 'liabilities',
    'transactions': 'transactions',
    'withdrawals': 'withdrawals',
    'deposits': 'deposits',
    'transfers': 'transfers',
  };

  @override
  final Iterable<Type> types = const <Type>[DataDestroyObject];
  @override
  final String wireName = 'DataDestroyObject';

  @override
  Object serialize(Serializers serializers, DataDestroyObject object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  DataDestroyObject deserialize(Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      DataDestroyObject.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
