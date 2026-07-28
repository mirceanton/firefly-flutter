//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'data_destroy_object.g.dart';

class DataDestroyObject extends EnumClass {

  @BuiltValueEnumConst(wireName: r'not_assets_liabilities')
  static const DataDestroyObject notAssetsLiabilities = _$notAssetsLiabilities;
  @BuiltValueEnumConst(wireName: r'budgets')
  static const DataDestroyObject budgets = _$budgets;
  @BuiltValueEnumConst(wireName: r'bills')
  static const DataDestroyObject bills = _$bills;
  @BuiltValueEnumConst(wireName: r'piggy_banks')
  static const DataDestroyObject piggyBanks = _$piggyBanks;
  @BuiltValueEnumConst(wireName: r'rules')
  static const DataDestroyObject rules = _$rules;
  @BuiltValueEnumConst(wireName: r'recurring')
  static const DataDestroyObject recurring = _$recurring;
  @BuiltValueEnumConst(wireName: r'categories')
  static const DataDestroyObject categories = _$categories;
  @BuiltValueEnumConst(wireName: r'tags')
  static const DataDestroyObject tags = _$tags;
  @BuiltValueEnumConst(wireName: r'object_groups')
  static const DataDestroyObject objectGroups = _$objectGroups;
  @BuiltValueEnumConst(wireName: r'accounts')
  static const DataDestroyObject accounts = _$accounts;
  @BuiltValueEnumConst(wireName: r'asset_accounts')
  static const DataDestroyObject assetAccounts = _$assetAccounts;
  @BuiltValueEnumConst(wireName: r'expense_accounts')
  static const DataDestroyObject expenseAccounts = _$expenseAccounts;
  @BuiltValueEnumConst(wireName: r'revenue_accounts')
  static const DataDestroyObject revenueAccounts = _$revenueAccounts;
  @BuiltValueEnumConst(wireName: r'liabilities')
  static const DataDestroyObject liabilities = _$liabilities;
  @BuiltValueEnumConst(wireName: r'transactions')
  static const DataDestroyObject transactions = _$transactions;
  @BuiltValueEnumConst(wireName: r'withdrawals')
  static const DataDestroyObject withdrawals = _$withdrawals;
  @BuiltValueEnumConst(wireName: r'deposits')
  static const DataDestroyObject deposits = _$deposits;
  @BuiltValueEnumConst(wireName: r'transfers')
  static const DataDestroyObject transfers = _$transfers;

  static Serializer<DataDestroyObject> get serializer => _$dataDestroyObjectSerializer;

  const DataDestroyObject._(String name): super(name);

  static BuiltSet<DataDestroyObject> get values => _$values;
  static DataDestroyObject valueOf(String name) => _$valueOf(name);
}

/// Optionally, enum_class can generate a mixin to go with your enum for use
/// with Angular. It exposes your enum constants as getters. So, if you mix it
/// in to your Dart component class, the values become available to the
/// corresponding Angular template.
///
/// Trigger mixin generation by writing a line like this one next to your enum.
abstract class DataDestroyObjectMixin = Object with _$DataDestroyObjectMixin;

