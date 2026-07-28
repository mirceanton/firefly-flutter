//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'transaction_type_property.g.dart';

class TransactionTypeProperty extends EnumClass {

  @BuiltValueEnumConst(wireName: r'withdrawal')
  static const TransactionTypeProperty withdrawal = _$withdrawal;
  @BuiltValueEnumConst(wireName: r'deposit')
  static const TransactionTypeProperty deposit = _$deposit;
  @BuiltValueEnumConst(wireName: r'transfer')
  static const TransactionTypeProperty transfer = _$transfer;
  @BuiltValueEnumConst(wireName: r'reconciliation')
  static const TransactionTypeProperty reconciliation = _$reconciliation;
  @BuiltValueEnumConst(wireName: r'opening balance')
  static const TransactionTypeProperty openingBalance = _$openingBalance;

  static Serializer<TransactionTypeProperty> get serializer => _$transactionTypePropertySerializer;

  const TransactionTypeProperty._(String name): super(name);

  static BuiltSet<TransactionTypeProperty> get values => _$values;
  static TransactionTypeProperty valueOf(String name) => _$valueOf(name);
}

/// Optionally, enum_class can generate a mixin to go with your enum for use
/// with Angular. It exposes your enum constants as getters. So, if you mix it
/// in to your Dart component class, the values become available to the
/// corresponding Angular template.
///
/// Trigger mixin generation by writing a line like this one next to your enum.
abstract class TransactionTypePropertyMixin = Object with _$TransactionTypePropertyMixin;

