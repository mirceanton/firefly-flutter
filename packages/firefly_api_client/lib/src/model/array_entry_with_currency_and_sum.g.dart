// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'array_entry_with_currency_and_sum.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ArrayEntryWithCurrencyAndSum extends ArrayEntryWithCurrencyAndSum {
  @override
  final String? currencyId;
  @override
  final String? currencyCode;
  @override
  final String? currencySymbol;
  @override
  final int? currencyDecimalPlaces;
  @override
  final String? sum;

  factory _$ArrayEntryWithCurrencyAndSum(
          [void Function(ArrayEntryWithCurrencyAndSumBuilder)? updates]) =>
      (ArrayEntryWithCurrencyAndSumBuilder()..update(updates))._build();

  _$ArrayEntryWithCurrencyAndSum._(
      {this.currencyId,
      this.currencyCode,
      this.currencySymbol,
      this.currencyDecimalPlaces,
      this.sum})
      : super._();
  @override
  ArrayEntryWithCurrencyAndSum rebuild(
          void Function(ArrayEntryWithCurrencyAndSumBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ArrayEntryWithCurrencyAndSumBuilder toBuilder() =>
      ArrayEntryWithCurrencyAndSumBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ArrayEntryWithCurrencyAndSum &&
        currencyId == other.currencyId &&
        currencyCode == other.currencyCode &&
        currencySymbol == other.currencySymbol &&
        currencyDecimalPlaces == other.currencyDecimalPlaces &&
        sum == other.sum;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, currencyId.hashCode);
    _$hash = $jc(_$hash, currencyCode.hashCode);
    _$hash = $jc(_$hash, currencySymbol.hashCode);
    _$hash = $jc(_$hash, currencyDecimalPlaces.hashCode);
    _$hash = $jc(_$hash, sum.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ArrayEntryWithCurrencyAndSum')
          ..add('currencyId', currencyId)
          ..add('currencyCode', currencyCode)
          ..add('currencySymbol', currencySymbol)
          ..add('currencyDecimalPlaces', currencyDecimalPlaces)
          ..add('sum', sum))
        .toString();
  }
}

class ArrayEntryWithCurrencyAndSumBuilder
    implements
        Builder<ArrayEntryWithCurrencyAndSum,
            ArrayEntryWithCurrencyAndSumBuilder> {
  _$ArrayEntryWithCurrencyAndSum? _$v;

  String? _currencyId;
  String? get currencyId => _$this._currencyId;
  set currencyId(String? currencyId) => _$this._currencyId = currencyId;

  String? _currencyCode;
  String? get currencyCode => _$this._currencyCode;
  set currencyCode(String? currencyCode) => _$this._currencyCode = currencyCode;

  String? _currencySymbol;
  String? get currencySymbol => _$this._currencySymbol;
  set currencySymbol(String? currencySymbol) =>
      _$this._currencySymbol = currencySymbol;

  int? _currencyDecimalPlaces;
  int? get currencyDecimalPlaces => _$this._currencyDecimalPlaces;
  set currencyDecimalPlaces(int? currencyDecimalPlaces) =>
      _$this._currencyDecimalPlaces = currencyDecimalPlaces;

  String? _sum;
  String? get sum => _$this._sum;
  set sum(String? sum) => _$this._sum = sum;

  ArrayEntryWithCurrencyAndSumBuilder() {
    ArrayEntryWithCurrencyAndSum._defaults(this);
  }

  ArrayEntryWithCurrencyAndSumBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _currencyId = $v.currencyId;
      _currencyCode = $v.currencyCode;
      _currencySymbol = $v.currencySymbol;
      _currencyDecimalPlaces = $v.currencyDecimalPlaces;
      _sum = $v.sum;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ArrayEntryWithCurrencyAndSum other) {
    _$v = other as _$ArrayEntryWithCurrencyAndSum;
  }

  @override
  void update(void Function(ArrayEntryWithCurrencyAndSumBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ArrayEntryWithCurrencyAndSum build() => _build();

  _$ArrayEntryWithCurrencyAndSum _build() {
    final _$result = _$v ??
        _$ArrayEntryWithCurrencyAndSum._(
          currencyId: currencyId,
          currencyCode: currencyCode,
          currencySymbol: currencySymbol,
          currencyDecimalPlaces: currencyDecimalPlaces,
          sum: sum,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
