//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'account_type_filter.g.dart';

class AccountTypeFilter extends EnumClass {

  @BuiltValueEnumConst(wireName: r'all')
  static const AccountTypeFilter all = _$all;
  @BuiltValueEnumConst(wireName: r'asset')
  static const AccountTypeFilter asset = _$asset;
  @BuiltValueEnumConst(wireName: r'cash')
  static const AccountTypeFilter cash = _$cash;
  @BuiltValueEnumConst(wireName: r'expense')
  static const AccountTypeFilter expense = _$expense;
  @BuiltValueEnumConst(wireName: r'revenue')
  static const AccountTypeFilter revenue = _$revenue;
  @BuiltValueEnumConst(wireName: r'special')
  static const AccountTypeFilter special = _$special;
  @BuiltValueEnumConst(wireName: r'hidden')
  static const AccountTypeFilter hidden = _$hidden;
  @BuiltValueEnumConst(wireName: r'liability')
  static const AccountTypeFilter liability = _$liability;
  @BuiltValueEnumConst(wireName: r'liabilities')
  static const AccountTypeFilter liabilities = _$liabilities;
  @BuiltValueEnumConst(wireName: r'Default account')
  static const AccountTypeFilter defaultAccount = _$defaultAccount;
  @BuiltValueEnumConst(wireName: r'Cash account')
  static const AccountTypeFilter cashAccount = _$cashAccount;
  @BuiltValueEnumConst(wireName: r'Asset account')
  static const AccountTypeFilter assetAccount = _$assetAccount;
  @BuiltValueEnumConst(wireName: r'Expense account')
  static const AccountTypeFilter expenseAccount = _$expenseAccount;
  @BuiltValueEnumConst(wireName: r'Revenue account')
  static const AccountTypeFilter revenueAccount = _$revenueAccount;
  @BuiltValueEnumConst(wireName: r'Initial balance account')
  static const AccountTypeFilter initialBalanceAccount = _$initialBalanceAccount;
  @BuiltValueEnumConst(wireName: r'Beneficiary account')
  static const AccountTypeFilter beneficiaryAccount = _$beneficiaryAccount;
  @BuiltValueEnumConst(wireName: r'Import account')
  static const AccountTypeFilter importAccount = _$importAccount;
  @BuiltValueEnumConst(wireName: r'Reconciliation account')
  static const AccountTypeFilter reconciliationAccount = _$reconciliationAccount;
  @BuiltValueEnumConst(wireName: r'Loan')
  static const AccountTypeFilter loan = _$loan;
  @BuiltValueEnumConst(wireName: r'Debt')
  static const AccountTypeFilter debt = _$debt;
  @BuiltValueEnumConst(wireName: r'Mortgage')
  static const AccountTypeFilter mortgage = _$mortgage;

  static Serializer<AccountTypeFilter> get serializer => _$accountTypeFilterSerializer;

  const AccountTypeFilter._(String name): super(name);

  static BuiltSet<AccountTypeFilter> get values => _$values;
  static AccountTypeFilter valueOf(String name) => _$valueOf(name);
}

/// Optionally, enum_class can generate a mixin to go with your enum for use
/// with Angular. It exposes your enum constants as getters. So, if you mix it
/// in to your Dart component class, the values become available to the
/// corresponding Angular template.
///
/// Trigger mixin generation by writing a line like this one next to your enum.
abstract class AccountTypeFilterMixin = Object with _$AccountTypeFilterMixin;

