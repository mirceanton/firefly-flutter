//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'recurrence_repetition_type.g.dart';

class RecurrenceRepetitionType extends EnumClass {

  /// The type of the repetition. ndom means: the n-th weekday of the month, where you can also specify which day of the week.
  @BuiltValueEnumConst(wireName: r'daily')
  static const RecurrenceRepetitionType daily = _$daily;
  /// The type of the repetition. ndom means: the n-th weekday of the month, where you can also specify which day of the week.
  @BuiltValueEnumConst(wireName: r'weekly')
  static const RecurrenceRepetitionType weekly = _$weekly;
  /// The type of the repetition. ndom means: the n-th weekday of the month, where you can also specify which day of the week.
  @BuiltValueEnumConst(wireName: r'ndom')
  static const RecurrenceRepetitionType ndom = _$ndom;
  /// The type of the repetition. ndom means: the n-th weekday of the month, where you can also specify which day of the week.
  @BuiltValueEnumConst(wireName: r'monthly')
  static const RecurrenceRepetitionType monthly = _$monthly;
  /// The type of the repetition. ndom means: the n-th weekday of the month, where you can also specify which day of the week.
  @BuiltValueEnumConst(wireName: r'yearly')
  static const RecurrenceRepetitionType yearly = _$yearly;

  static Serializer<RecurrenceRepetitionType> get serializer => _$recurrenceRepetitionTypeSerializer;

  const RecurrenceRepetitionType._(String name): super(name);

  static BuiltSet<RecurrenceRepetitionType> get values => _$values;
  static RecurrenceRepetitionType valueOf(String name) => _$valueOf(name);
}

/// Optionally, enum_class can generate a mixin to go with your enum for use
/// with Angular. It exposes your enum constants as getters. So, if you mix it
/// in to your Dart component class, the values become available to the
/// corresponding Angular template.
///
/// Trigger mixin generation by writing a line like this one next to your enum.
abstract class RecurrenceRepetitionTypeMixin = Object with _$RecurrenceRepetitionTypeMixin;

