//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'auto_budget_period.g.dart';

class AutoBudgetPeriod extends EnumClass {

  /// Period for the auto budget
  @BuiltValueEnumConst(wireName: r'daily')
  static const AutoBudgetPeriod daily = _$daily;
  /// Period for the auto budget
  @BuiltValueEnumConst(wireName: r'weekly')
  static const AutoBudgetPeriod weekly = _$weekly;
  /// Period for the auto budget
  @BuiltValueEnumConst(wireName: r'monthly')
  static const AutoBudgetPeriod monthly = _$monthly;
  /// Period for the auto budget
  @BuiltValueEnumConst(wireName: r'quarterly')
  static const AutoBudgetPeriod quarterly = _$quarterly;
  /// Period for the auto budget
  @BuiltValueEnumConst(wireName: r'half-year')
  static const AutoBudgetPeriod halfYear = _$halfYear;
  /// Period for the auto budget
  @BuiltValueEnumConst(wireName: r'yearly')
  static const AutoBudgetPeriod yearly = _$yearly;

  static Serializer<AutoBudgetPeriod> get serializer => _$autoBudgetPeriodSerializer;

  const AutoBudgetPeriod._(String name): super(name);

  static BuiltSet<AutoBudgetPeriod> get values => _$values;
  static AutoBudgetPeriod valueOf(String name) => _$valueOf(name);
}

/// Optionally, enum_class can generate a mixin to go with your enum for use
/// with Angular. It exposes your enum constants as getters. So, if you mix it
/// in to your Dart component class, the values become available to the
/// corresponding Angular template.
///
/// Trigger mixin generation by writing a line like this one next to your enum.
abstract class AutoBudgetPeriodMixin = Object with _$AutoBudgetPeriodMixin;

