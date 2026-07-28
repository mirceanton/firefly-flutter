// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'chart_data_point.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ChartDataPoint extends ChartDataPoint {
  @override
  final String? key;

  factory _$ChartDataPoint([void Function(ChartDataPointBuilder)? updates]) =>
      (ChartDataPointBuilder()..update(updates))._build();

  _$ChartDataPoint._({this.key}) : super._();
  @override
  ChartDataPoint rebuild(void Function(ChartDataPointBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ChartDataPointBuilder toBuilder() => ChartDataPointBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ChartDataPoint && key == other.key;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, key.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ChartDataPoint')..add('key', key))
        .toString();
  }
}

class ChartDataPointBuilder
    implements Builder<ChartDataPoint, ChartDataPointBuilder> {
  _$ChartDataPoint? _$v;

  String? _key;
  String? get key => _$this._key;
  set key(String? key) => _$this._key = key;

  ChartDataPointBuilder() {
    ChartDataPoint._defaults(this);
  }

  ChartDataPointBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _key = $v.key;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ChartDataPoint other) {
    _$v = other as _$ChartDataPoint;
  }

  @override
  void update(void Function(ChartDataPointBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ChartDataPoint build() => _build();

  _$ChartDataPoint _build() {
    final _$result = _$v ??
        _$ChartDataPoint._(
          key: key,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
