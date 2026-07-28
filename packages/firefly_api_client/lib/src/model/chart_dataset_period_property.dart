//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'chart_dataset_period_property.g.dart';

class ChartDatasetPeriodProperty extends EnumClass {

  /// Period of the chart.
  @BuiltValueEnumConst(wireName: r'1D')
  static const ChartDatasetPeriodProperty n1d = _$n1d;
  /// Period of the chart.
  @BuiltValueEnumConst(wireName: r'1W')
  static const ChartDatasetPeriodProperty n1w = _$n1w;
  /// Period of the chart.
  @BuiltValueEnumConst(wireName: r'1M')
  static const ChartDatasetPeriodProperty n1m = _$n1m;
  /// Period of the chart.
  @BuiltValueEnumConst(wireName: r'3M')
  static const ChartDatasetPeriodProperty n3m = _$n3m;
  /// Period of the chart.
  @BuiltValueEnumConst(wireName: r'1Y')
  static const ChartDatasetPeriodProperty n1y = _$n1y;
  /// Period of the chart.
  @BuiltValueEnumConst(wireName: r'custom')
  static const ChartDatasetPeriodProperty custom = _$custom;

  static Serializer<ChartDatasetPeriodProperty> get serializer => _$chartDatasetPeriodPropertySerializer;

  const ChartDatasetPeriodProperty._(String name): super(name);

  static BuiltSet<ChartDatasetPeriodProperty> get values => _$values;
  static ChartDatasetPeriodProperty valueOf(String name) => _$valueOf(name);
}

/// Optionally, enum_class can generate a mixin to go with your enum for use
/// with Angular. It exposes your enum constants as getters. So, if you mix it
/// in to your Dart component class, the values become available to the
/// corresponding Angular template.
///
/// Trigger mixin generation by writing a line like this one next to your enum.
abstract class ChartDatasetPeriodPropertyMixin = Object with _$ChartDatasetPeriodPropertyMixin;

