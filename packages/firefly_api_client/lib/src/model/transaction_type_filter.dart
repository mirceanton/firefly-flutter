//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'transaction_type_filter.g.dart';

class TransactionTypeFilter extends EnumClass {

  @BuiltValueEnumConst(wireName: r'all')
  static const TransactionTypeFilter all = _$all;
  @BuiltValueEnumConst(wireName: r'withdrawal')
  static const TransactionTypeFilter withdrawal = _$withdrawal;
  @BuiltValueEnumConst(wireName: r'withdrawals')
  static const TransactionTypeFilter withdrawals = _$withdrawals;
  @BuiltValueEnumConst(wireName: r'expense')
  static const TransactionTypeFilter expense = _$expense;
  @BuiltValueEnumConst(wireName: r'deposit')
  static const TransactionTypeFilter deposit = _$deposit;
  @BuiltValueEnumConst(wireName: r'deposits')
  static const TransactionTypeFilter deposits = _$deposits;
  @BuiltValueEnumConst(wireName: r'income')
  static const TransactionTypeFilter income = _$income;
  @BuiltValueEnumConst(wireName: r'transfer')
  static const TransactionTypeFilter transfer = _$transfer;
  @BuiltValueEnumConst(wireName: r'transfers')
  static const TransactionTypeFilter transfers = _$transfers;
  @BuiltValueEnumConst(wireName: r'opening_balance')
  static const TransactionTypeFilter openingBalance = _$openingBalance;
  @BuiltValueEnumConst(wireName: r'reconciliation')
  static const TransactionTypeFilter reconciliation = _$reconciliation;
  @BuiltValueEnumConst(wireName: r'special')
  static const TransactionTypeFilter special = _$special;
  @BuiltValueEnumConst(wireName: r'specials')
  static const TransactionTypeFilter specials = _$specials;
  @BuiltValueEnumConst(wireName: r'default')
  static const TransactionTypeFilter default_ = _$default_;

  static Serializer<TransactionTypeFilter> get serializer => _$transactionTypeFilterSerializer;

  const TransactionTypeFilter._(String name): super(name);

  static BuiltSet<TransactionTypeFilter> get values => _$values;
  static TransactionTypeFilter valueOf(String name) => _$valueOf(name);
}

/// Optionally, enum_class can generate a mixin to go with your enum for use
/// with Angular. It exposes your enum constants as getters. So, if you mix it
/// in to your Dart component class, the values become available to the
/// corresponding Angular template.
///
/// Trigger mixin generation by writing a line like this one next to your enum.
abstract class TransactionTypeFilterMixin = Object with _$TransactionTypeFilterMixin;

