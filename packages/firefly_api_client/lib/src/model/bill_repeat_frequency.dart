//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'bill_repeat_frequency.g.dart';

class BillRepeatFrequency extends EnumClass {

  /// How often the bill must be paid.
  @BuiltValueEnumConst(wireName: r'weekly')
  static const BillRepeatFrequency weekly = _$weekly;
  /// How often the bill must be paid.
  @BuiltValueEnumConst(wireName: r'monthly')
  static const BillRepeatFrequency monthly = _$monthly;
  /// How often the bill must be paid.
  @BuiltValueEnumConst(wireName: r'quarterly')
  static const BillRepeatFrequency quarterly = _$quarterly;
  /// How often the bill must be paid.
  @BuiltValueEnumConst(wireName: r'half-year')
  static const BillRepeatFrequency halfYear = _$halfYear;
  /// How often the bill must be paid.
  @BuiltValueEnumConst(wireName: r'yearly')
  static const BillRepeatFrequency yearly = _$yearly;

  static Serializer<BillRepeatFrequency> get serializer => _$billRepeatFrequencySerializer;

  const BillRepeatFrequency._(String name): super(name);

  static BuiltSet<BillRepeatFrequency> get values => _$values;
  static BillRepeatFrequency valueOf(String name) => _$valueOf(name);
}

/// Optionally, enum_class can generate a mixin to go with your enum for use
/// with Angular. It exposes your enum constants as getters. So, if you mix it
/// in to your Dart component class, the values become available to the
/// corresponding Angular template.
///
/// Trigger mixin generation by writing a line like this one next to your enum.
abstract class BillRepeatFrequencyMixin = Object with _$BillRepeatFrequencyMixin;

