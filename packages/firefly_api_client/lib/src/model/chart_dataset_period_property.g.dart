// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'chart_dataset_period_property.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const ChartDatasetPeriodProperty _$n1d =
    const ChartDatasetPeriodProperty._('n1d');
const ChartDatasetPeriodProperty _$n1w =
    const ChartDatasetPeriodProperty._('n1w');
const ChartDatasetPeriodProperty _$n1m =
    const ChartDatasetPeriodProperty._('n1m');
const ChartDatasetPeriodProperty _$n3m =
    const ChartDatasetPeriodProperty._('n3m');
const ChartDatasetPeriodProperty _$n1y =
    const ChartDatasetPeriodProperty._('n1y');
const ChartDatasetPeriodProperty _$custom =
    const ChartDatasetPeriodProperty._('custom');

ChartDatasetPeriodProperty _$valueOf(String name) {
  switch (name) {
    case 'n1d':
      return _$n1d;
    case 'n1w':
      return _$n1w;
    case 'n1m':
      return _$n1m;
    case 'n3m':
      return _$n3m;
    case 'n1y':
      return _$n1y;
    case 'custom':
      return _$custom;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<ChartDatasetPeriodProperty> _$values =
    BuiltSet<ChartDatasetPeriodProperty>(const <ChartDatasetPeriodProperty>[
  _$n1d,
  _$n1w,
  _$n1m,
  _$n3m,
  _$n1y,
  _$custom,
]);

class _$ChartDatasetPeriodPropertyMeta {
  const _$ChartDatasetPeriodPropertyMeta();
  ChartDatasetPeriodProperty get n1d => _$n1d;
  ChartDatasetPeriodProperty get n1w => _$n1w;
  ChartDatasetPeriodProperty get n1m => _$n1m;
  ChartDatasetPeriodProperty get n3m => _$n3m;
  ChartDatasetPeriodProperty get n1y => _$n1y;
  ChartDatasetPeriodProperty get custom => _$custom;
  ChartDatasetPeriodProperty valueOf(String name) => _$valueOf(name);
  BuiltSet<ChartDatasetPeriodProperty> get values => _$values;
}

abstract class _$ChartDatasetPeriodPropertyMixin {
  // ignore: non_constant_identifier_names
  _$ChartDatasetPeriodPropertyMeta get ChartDatasetPeriodProperty =>
      const _$ChartDatasetPeriodPropertyMeta();
}

Serializer<ChartDatasetPeriodProperty> _$chartDatasetPeriodPropertySerializer =
    _$ChartDatasetPeriodPropertySerializer();

class _$ChartDatasetPeriodPropertySerializer
    implements PrimitiveSerializer<ChartDatasetPeriodProperty> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'n1d': '1D',
    'n1w': '1W',
    'n1m': '1M',
    'n3m': '3M',
    'n1y': '1Y',
    'custom': 'custom',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    '1D': 'n1d',
    '1W': 'n1w',
    '1M': 'n1m',
    '3M': 'n3m',
    '1Y': 'n1y',
    'custom': 'custom',
  };

  @override
  final Iterable<Type> types = const <Type>[ChartDatasetPeriodProperty];
  @override
  final String wireName = 'ChartDatasetPeriodProperty';

  @override
  Object serialize(Serializers serializers, ChartDatasetPeriodProperty object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  ChartDatasetPeriodProperty deserialize(
          Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      ChartDatasetPeriodProperty.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
