// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'account_type_property.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const AccountTypeProperty _$defaultAccount =
    const AccountTypeProperty._('defaultAccount');
const AccountTypeProperty _$cashAccount =
    const AccountTypeProperty._('cashAccount');
const AccountTypeProperty _$assetAccount =
    const AccountTypeProperty._('assetAccount');
const AccountTypeProperty _$expenseAccount =
    const AccountTypeProperty._('expenseAccount');
const AccountTypeProperty _$revenueAccount =
    const AccountTypeProperty._('revenueAccount');
const AccountTypeProperty _$initialBalanceAccount =
    const AccountTypeProperty._('initialBalanceAccount');
const AccountTypeProperty _$beneficiaryAccount =
    const AccountTypeProperty._('beneficiaryAccount');
const AccountTypeProperty _$importAccount =
    const AccountTypeProperty._('importAccount');
const AccountTypeProperty _$reconciliationAccount =
    const AccountTypeProperty._('reconciliationAccount');
const AccountTypeProperty _$loan = const AccountTypeProperty._('loan');
const AccountTypeProperty _$debt = const AccountTypeProperty._('debt');
const AccountTypeProperty _$mortgage = const AccountTypeProperty._('mortgage');

AccountTypeProperty _$valueOf(String name) {
  switch (name) {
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

final BuiltSet<AccountTypeProperty> _$values =
    BuiltSet<AccountTypeProperty>(const <AccountTypeProperty>[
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

class _$AccountTypePropertyMeta {
  const _$AccountTypePropertyMeta();
  AccountTypeProperty get defaultAccount => _$defaultAccount;
  AccountTypeProperty get cashAccount => _$cashAccount;
  AccountTypeProperty get assetAccount => _$assetAccount;
  AccountTypeProperty get expenseAccount => _$expenseAccount;
  AccountTypeProperty get revenueAccount => _$revenueAccount;
  AccountTypeProperty get initialBalanceAccount => _$initialBalanceAccount;
  AccountTypeProperty get beneficiaryAccount => _$beneficiaryAccount;
  AccountTypeProperty get importAccount => _$importAccount;
  AccountTypeProperty get reconciliationAccount => _$reconciliationAccount;
  AccountTypeProperty get loan => _$loan;
  AccountTypeProperty get debt => _$debt;
  AccountTypeProperty get mortgage => _$mortgage;
  AccountTypeProperty valueOf(String name) => _$valueOf(name);
  BuiltSet<AccountTypeProperty> get values => _$values;
}

abstract class _$AccountTypePropertyMixin {
  // ignore: non_constant_identifier_names
  _$AccountTypePropertyMeta get AccountTypeProperty =>
      const _$AccountTypePropertyMeta();
}

Serializer<AccountTypeProperty> _$accountTypePropertySerializer =
    _$AccountTypePropertySerializer();

class _$AccountTypePropertySerializer
    implements PrimitiveSerializer<AccountTypeProperty> {
  static const Map<String, Object> _toWire = const <String, Object>{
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
  final Iterable<Type> types = const <Type>[AccountTypeProperty];
  @override
  final String wireName = 'AccountTypeProperty';

  @override
  Object serialize(Serializers serializers, AccountTypeProperty object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  AccountTypeProperty deserialize(Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      AccountTypeProperty.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
