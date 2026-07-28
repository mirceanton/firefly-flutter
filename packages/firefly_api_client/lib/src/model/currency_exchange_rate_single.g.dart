// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'currency_exchange_rate_single.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$CurrencyExchangeRateSingle extends CurrencyExchangeRateSingle {
  @override
  final CurrencyExchangeRateRead data;

  factory _$CurrencyExchangeRateSingle(
          [void Function(CurrencyExchangeRateSingleBuilder)? updates]) =>
      (CurrencyExchangeRateSingleBuilder()..update(updates))._build();

  _$CurrencyExchangeRateSingle._({required this.data}) : super._();
  @override
  CurrencyExchangeRateSingle rebuild(
          void Function(CurrencyExchangeRateSingleBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  CurrencyExchangeRateSingleBuilder toBuilder() =>
      CurrencyExchangeRateSingleBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is CurrencyExchangeRateSingle && data == other.data;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, data.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'CurrencyExchangeRateSingle')
          ..add('data', data))
        .toString();
  }
}

class CurrencyExchangeRateSingleBuilder
    implements
        Builder<CurrencyExchangeRateSingle, CurrencyExchangeRateSingleBuilder> {
  _$CurrencyExchangeRateSingle? _$v;

  CurrencyExchangeRateReadBuilder? _data;
  CurrencyExchangeRateReadBuilder get data =>
      _$this._data ??= CurrencyExchangeRateReadBuilder();
  set data(CurrencyExchangeRateReadBuilder? data) => _$this._data = data;

  CurrencyExchangeRateSingleBuilder() {
    CurrencyExchangeRateSingle._defaults(this);
  }

  CurrencyExchangeRateSingleBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _data = $v.data.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(CurrencyExchangeRateSingle other) {
    _$v = other as _$CurrencyExchangeRateSingle;
  }

  @override
  void update(void Function(CurrencyExchangeRateSingleBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  CurrencyExchangeRateSingle build() => _build();

  _$CurrencyExchangeRateSingle _build() {
    _$CurrencyExchangeRateSingle _$result;
    try {
      _$result = _$v ??
          _$CurrencyExchangeRateSingle._(
            data: data.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'data';
        data.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'CurrencyExchangeRateSingle', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
