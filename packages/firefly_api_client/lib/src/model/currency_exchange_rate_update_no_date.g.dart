// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'currency_exchange_rate_update_no_date.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$CurrencyExchangeRateUpdateNoDate
    extends CurrencyExchangeRateUpdateNoDate {
  @override
  final String rate;

  factory _$CurrencyExchangeRateUpdateNoDate(
          [void Function(CurrencyExchangeRateUpdateNoDateBuilder)? updates]) =>
      (CurrencyExchangeRateUpdateNoDateBuilder()..update(updates))._build();

  _$CurrencyExchangeRateUpdateNoDate._({required this.rate}) : super._();
  @override
  CurrencyExchangeRateUpdateNoDate rebuild(
          void Function(CurrencyExchangeRateUpdateNoDateBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  CurrencyExchangeRateUpdateNoDateBuilder toBuilder() =>
      CurrencyExchangeRateUpdateNoDateBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is CurrencyExchangeRateUpdateNoDate && rate == other.rate;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, rate.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'CurrencyExchangeRateUpdateNoDate')
          ..add('rate', rate))
        .toString();
  }
}

class CurrencyExchangeRateUpdateNoDateBuilder
    implements
        Builder<CurrencyExchangeRateUpdateNoDate,
            CurrencyExchangeRateUpdateNoDateBuilder> {
  _$CurrencyExchangeRateUpdateNoDate? _$v;

  String? _rate;
  String? get rate => _$this._rate;
  set rate(String? rate) => _$this._rate = rate;

  CurrencyExchangeRateUpdateNoDateBuilder() {
    CurrencyExchangeRateUpdateNoDate._defaults(this);
  }

  CurrencyExchangeRateUpdateNoDateBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _rate = $v.rate;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(CurrencyExchangeRateUpdateNoDate other) {
    _$v = other as _$CurrencyExchangeRateUpdateNoDate;
  }

  @override
  void update(void Function(CurrencyExchangeRateUpdateNoDateBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  CurrencyExchangeRateUpdateNoDate build() => _build();

  _$CurrencyExchangeRateUpdateNoDate _build() {
    final _$result = _$v ??
        _$CurrencyExchangeRateUpdateNoDate._(
          rate: BuiltValueNullFieldError.checkNotNull(
              rate, r'CurrencyExchangeRateUpdateNoDate', 'rate'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
