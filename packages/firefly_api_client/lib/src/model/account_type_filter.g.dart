// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'account_type_filter.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const AccountTypeFilter _$all = const AccountTypeFilter._('all');
const AccountTypeFilter _$asset = const AccountTypeFilter._('asset');
const AccountTypeFilter _$cash = const AccountTypeFilter._('cash');
const AccountTypeFilter _$expense = const AccountTypeFilter._('expense');
const AccountTypeFilter _$revenue = const AccountTypeFilter._('revenue');
const AccountTypeFilter _$special = const AccountTypeFilter._('special');
const AccountTypeFilter _$hidden = const AccountTypeFilter._('hidden');
const AccountTypeFilter _$liability = const AccountTypeFilter._('liability');
const AccountTypeFilter _$liabilities =
    const AccountTypeFilter._('liabilities');
const AccountTypeFilter _$defaultAccount =
    const AccountTypeFilter._('defaultAccount');
const AccountTypeFilter _$cashAccount =
    const AccountTypeFilter._('cashAccount');
const AccountTypeFilter _$assetAccount =
    const AccountTypeFilter._('assetAccount');
const AccountTypeFilter _$expenseAccount =
    const AccountTypeFilter._('expenseAccount');
const AccountTypeFilter _$revenueAccount =
    const AccountTypeFilter._('revenueAccount');
const AccountTypeFilter _$initialBalanceAccount =
    const AccountTypeFilter._('initialBalanceAccount');
const AccountTypeFilter _$beneficiaryAccount =
    const AccountTypeFilter._('beneficiaryAccount');
const AccountTypeFilter _$importAccount =
    const AccountTypeFilter._('importAccount');
const AccountTypeFilter _$reconciliationAccount =
    const AccountTypeFilter._('reconciliationAccount');
const AccountTypeFilter _$loan = const AccountTypeFilter._('loan');
const AccountTypeFilter _$debt = const AccountTypeFilter._('debt');
const AccountTypeFilter _$mortgage = const AccountTypeFilter._('mortgage');

AccountTypeFilter _$valueOf(String name) {
  switch (name) {
    case 'all':
      return _$all;
    case 'asset':
      return _$asset;
    case 'cash':
      return _$cash;
    case 'expense':
      return _$expense;
    case 'revenue':
      return _$revenue;
    case 'special':
      return _$special;
    case 'hidden':
      return _$hidden;
    case 'liability':
      return _$liability;
    case 'liabilities':
      return _$liabilities;
    case 'defaultAccount':
      return _$defaultAccount;
    case 'cashAccount':
      return _$cashAccount;
    case 'assetAccount':
      return _$assetAccount;
    case 'expenseAccount':
      return _$expenseAccount;
    case 'revenueAccount':
      return _$revenueAccount;
    case 'initialBalanceAccount':
      return _$initialBalanceAccount;
    case 'beneficiaryAccount':
      return _$beneficiaryAccount;
    case 'importAccount':
      return _$importAccount;
    case 'reconciliationAccount':
      return _$reconciliationAccount;
    case 'loan':
      return _$loan;
    case 'debt':
      return _$debt;
    case 'mortgage':
      return _$mortgage;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<AccountTypeFilter> _$values =
    BuiltSet<AccountTypeFilter>(const <AccountTypeFilter>[
  _$all,
  _$asset,
  _$cash,
  _$expense,
  _$revenue,
  _$special,
  _$hidden,
  _$liability,
  _$liabilities,
  _$defaultAccount,
  _$cashAccount,
  _$assetAccount,
  _$expenseAccount,
  _$revenueAccount,
  _$initialBalanceAccount,
  _$beneficiaryAccount,
  _$importAccount,
  _$reconciliationAccount,
  _$loan,
  _$debt,
  _$mortgage,
]);

class _$AccountTypeFilterMeta {
  const _$AccountTypeFilterMeta();
  AccountTypeFilter get all => _$all;
  AccountTypeFilter get asset => _$asset;
  AccountTypeFilter get cash => _$cash;
  AccountTypeFilter get expense => _$expense;
  AccountTypeFilter get revenue => _$revenue;
  AccountTypeFilter get special => _$special;
  AccountTypeFilter get hidden => _$hidden;
  AccountTypeFilter get liability => _$liability;
  AccountTypeFilter get liabilities => _$liabilities;
  AccountTypeFilter get defaultAccount => _$defaultAccount;
  AccountTypeFilter get cashAccount => _$cashAccount;
  AccountTypeFilter get assetAccount => _$assetAccount;
  AccountTypeFilter get expenseAccount => _$expenseAccount;
  AccountTypeFilter get revenueAccount => _$revenueAccount;
  AccountTypeFilter get initialBalanceAccount => _$initialBalanceAccount;
  AccountTypeFilter get beneficiaryAccount => _$beneficiaryAccount;
  AccountTypeFilter get importAccount => _$importAccount;
  AccountTypeFilter get reconciliationAccount => _$reconciliationAccount;
  AccountTypeFilter get loan => _$loan;
  AccountTypeFilter get debt => _$debt;
  AccountTypeFilter get mortgage => _$mortgage;
  AccountTypeFilter valueOf(String name) => _$valueOf(name);
  BuiltSet<AccountTypeFilter> get values => _$values;
}

abstract class _$AccountTypeFilterMixin {
  // ignore: non_constant_identifier_names
  _$AccountTypeFilterMeta get AccountTypeFilter =>
      const _$AccountTypeFilterMeta();
}

Serializer<AccountTypeFilter> _$accountTypeFilterSerializer =
    _$AccountTypeFilterSerializer();

class _$AccountTypeFilterSerializer
    implements PrimitiveSerializer<AccountTypeFilter> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'all': 'all',
    'asset': 'asset',
    'cash': 'cash',
    'expense': 'expense',
    'revenue': 'revenue',
    'special': 'special',
    'hidden': 'hidden',
    'liability': 'liability',
    'liabilities': 'liabilities',
    'defaultAccount': 'Default account',
    'cashAccount': 'Cash account',
    'assetAccount': 'Asset account',
    'expenseAccount': 'Expense account',
    'revenueAccount': 'Revenue account',
    'initialBalanceAccount': 'Initial balance account',
    'beneficiaryAccount': 'Beneficiary account',
    'importAccount': 'Import account',
    'reconciliationAccount': 'Reconciliation account',
    'loan': 'Loan',
    'debt': 'Debt',
    'mortgage': 'Mortgage',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'all': 'all',
    'asset': 'asset',
    'cash': 'cash',
    'expense': 'expense',
    'revenue': 'revenue',
    'special': 'special',
    'hidden': 'hidden',
    'liability': 'liability',
    'liabilities': 'liabilities',
    'Default account': 'defaultAccount',
    'Cash account': 'cashAccount',
    'Asset account': 'assetAccount',
    'Expense account': 'expenseAccount',
    'Revenue account': 'revenueAccount',
    'Initial balance account': 'initialBalanceAccount',
    'Beneficiary account': 'beneficiaryAccount',
    'Import account': 'importAccount',
    'Reconciliation account': 'reconciliationAccount',
    'Loan': 'loan',
    'Debt': 'debt',
    'Mortgage': 'mortgage',
  };

  @override
  final Iterable<Type> types = const <Type>[AccountTypeFilter];
  @override
  final String wireName = 'AccountTypeFilter';

  @override
  Object serialize(Serializers serializers, AccountTypeFilter object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  AccountTypeFilter deserialize(Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      AccountTypeFilter.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
