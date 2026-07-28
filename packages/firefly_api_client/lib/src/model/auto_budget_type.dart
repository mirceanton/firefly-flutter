//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'auto_budget_type.g.dart';

class AutoBudgetType extends EnumClass {

  /// The type of auto-budget that Firefly III must create.
  @BuiltValueEnumConst(wireName: r'reset')
  static const AutoBudgetType reset = _$reset;
  /// The type of auto-budget that Firefly III must create.
  @BuiltValueEnumConst(wireName: r'rollover')
  static const AutoBudgetType rollover = _$rollover;
  /// The type of auto-budget that Firefly III must create.
  @BuiltValueEnumConst(wireName: r'none')
  static const AutoBudgetType none = _$none;

  static Serializer<AutoBudgetType> get serializer => _$autoBudgetTypeSerializer;

  const AutoBudgetType._(String name): super(name);

  static BuiltSet<AutoBudgetType> get values => _$values;
  static AutoBudgetType valueOf(String name) => _$valueOf(name);
}

/// Optionally, enum_class can generate a mixin to go with your enum for use
/// with Angular. It exposes your enum constants as getters. So, if you mix it
/// in to your Dart component class, the values become available to the
/// corresponding Angular template.
///
/// Trigger mixin generation by writing a line like this one next to your enum.
abstract class AutoBudgetTypeMixin = Object with _$AutoBudgetTypeMixin;

