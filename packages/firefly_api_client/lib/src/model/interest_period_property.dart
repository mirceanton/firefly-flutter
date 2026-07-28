//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'interest_period_property.g.dart';

class InterestPeriodProperty extends EnumClass {

  /// Mandatory when type is liability. Period over which the interest is calculated.
  @BuiltValueEnumConst(wireName: r'daily')
  static const InterestPeriodProperty daily = _$daily;
  /// Mandatory when type is liability. Period over which the interest is calculated.
  @BuiltValueEnumConst(wireName: r'weekly')
  static const InterestPeriodProperty weekly = _$weekly;
  /// Mandatory when type is liability. Period over which the interest is calculated.
  @BuiltValueEnumConst(wireName: r'monthly')
  static const InterestPeriodProperty monthly = _$monthly;
  /// Mandatory when type is liability. Period over which the interest is calculated.
  @BuiltValueEnumConst(wireName: r'quarterly')
  static const InterestPeriodProperty quarterly = _$quarterly;
  /// Mandatory when type is liability. Period over which the interest is calculated.
  @BuiltValueEnumConst(wireName: r'half-year')
  static const InterestPeriodProperty halfYear = _$halfYear;
  /// Mandatory when type is liability. Period over which the interest is calculated.
  @BuiltValueEnumConst(wireName: r'yearly')
  static const InterestPeriodProperty yearly = _$yearly;

  static Serializer<InterestPeriodProperty> get serializer => _$interestPeriodPropertySerializer;

  const InterestPeriodProperty._(String name): super(name);

  static BuiltSet<InterestPeriodProperty> get values => _$values;
  static InterestPeriodProperty valueOf(String name) => _$valueOf(name);
}

/// Optionally, enum_class can generate a mixin to go with your enum for use
/// with Angular. It exposes your enum constants as getters. So, if you mix it
/// in to your Dart component class, the values become available to the
/// corresponding Angular template.
///
/// Trigger mixin generation by writing a line like this one next to your enum.
abstract class InterestPeriodPropertyMixin = Object with _$InterestPeriodPropertyMixin;

