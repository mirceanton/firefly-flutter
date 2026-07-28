//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'account_type_property.g.dart';

class AccountTypeProperty extends EnumClass {

  @BuiltValueEnumConst(wireName: r'Default account')
  static const AccountTypeProperty defaultAccount = _$defaultAccount;
  @BuiltValueEnumConst(wireName: r'Cash account')
  static const AccountTypeProperty cashAccount = _$cashAccount;
  @BuiltValueEnumConst(wireName: r'Asset account')
  static const AccountTypeProperty assetAccount = _$assetAccount;
  @BuiltValueEnumConst(wireName: r'Expense account')
  static const AccountTypeProperty expenseAccount = _$expenseAccount;
  @BuiltValueEnumConst(wireName: r'Revenue account')
  static const AccountTypeProperty revenueAccount = _$revenueAccount;
  @BuiltValueEnumConst(wireName: r'Initial balance account')
  static const AccountTypeProperty initialBalanceAccount = _$initialBalanceAccount;
  @BuiltValueEnumConst(wireName: r'Beneficiary account')
  static const AccountTypeProperty beneficiaryAccount = _$beneficiaryAccount;
  @BuiltValueEnumConst(wireName: r'Import account')
  static const AccountTypeProperty importAccount = _$importAccount;
  @BuiltValueEnumConst(wireName: r'Reconciliation account')
  static const AccountTypeProperty reconciliationAccount = _$reconciliationAccount;
  @BuiltValueEnumConst(wireName: r'Loan')
  static const AccountTypeProperty loan = _$loan;
  @BuiltValueEnumConst(wireName: r'Debt')
  static const AccountTypeProperty debt = _$debt;
  @BuiltValueEnumConst(wireName: r'Mortgage')
  static const AccountTypeProperty mortgage = _$mortgage;

  static Serializer<AccountTypeProperty> get serializer => _$accountTypePropertySerializer;

  const AccountTypeProperty._(String name): super(name);

  static BuiltSet<AccountTypeProperty> get values => _$values;
  static AccountTypeProperty valueOf(String name) => _$valueOf(name);
}

/// Optionally, enum_class can generate a mixin to go with your enum for use
/// with Angular. It exposes your enum constants as getters. So, if you mix it
/// in to your Dart component class, the values become available to the
/// corresponding Angular template.
///
/// Trigger mixin generation by writing a line like this one next to your enum.
abstract class AccountTypePropertyMixin = Object with _$AccountTypePropertyMixin;

