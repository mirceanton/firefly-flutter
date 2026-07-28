// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'currency_exchange_rate_update.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$CurrencyExchangeRateUpdate extends CurrencyExchangeRateUpdate {
  @override
  final Date date;
  @override
  final String rate;
  @override
  final String? from;
  @override
  final String? to;

  factory _$CurrencyExchangeRateUpdate(
          [void Function(CurrencyExchangeRateUpdateBuilder)? updates]) =>
      (CurrencyExchangeRateUpdateBuilder()..update(updates))._build();

  _$CurrencyExchangeRateUpdate._(
      {required this.date, required this.rate, this.from, this.to})
      : super._();
  @override
  CurrencyExchangeRateUpdate rebuild(
          void Function(CurrencyExchangeRateUpdateBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  CurrencyExchangeRateUpdateBuilder toBuilder() =>
      CurrencyExchangeRateUpdateBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is CurrencyExchangeRateUpdate &&
        date == other.date &&
        rate == other.rate &&
        from == other.from &&
        to == other.to;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, date.hashCode);
    _$hash = $jc(_$hash, rate.hashCode);
    _$hash = $jc(_$hash, from.hashCode);
    _$hash = $jc(_$hash, to.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'CurrencyExchangeRateUpdate')
          ..add('date', date)
          ..add('rate', rate)
          ..add('from', from)
          ..add('to', to))
        .toString();
  }
}

class CurrencyExchangeRateUpdateBuilder
    implements
        Builder<CurrencyExchangeRateUpdate, CurrencyExchangeRateUpdateBuilder> {
  _$CurrencyExchangeRateUpdate? _$v;

  Date? _date;
  Date? get date => _$this._date;
  set date(Date? date) => _$this._date = date;

  String? _rate;
  String? get rate => _$this._rate;
  set rate(String? rate) => _$this._rate = rate;

  String? _from;
  String? get from => _$this._from;
  set from(String? from) => _$this._from = from;

  String? _to;
  String? get to => _$this._to;
  set to(String? to) => _$this._to = to;

  CurrencyExchangeRateUpdateBuilder() {
    CurrencyExchangeRateUpdate._defaults(this);
  }

  CurrencyExchangeRateUpdateBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _date = $v.date;
      _rate = $v.rate;
      _from = $v.from;
      _to = $v.to;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(CurrencyExchangeRateUpdate other) {
    _$v = other as _$CurrencyExchangeRateUpdate;
  }

  @override
  void update(void Function(CurrencyExchangeRateUpdateBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  CurrencyExchangeRateUpdate build() => _build();

  _$CurrencyExchangeRateUpdate _build() {
    final _$result = _$v ??
        _$CurrencyExchangeRateUpdate._(
          date: BuiltValueNullFieldError.checkNotNull(
              date, r'CurrencyExchangeRateUpdate', 'date'),
          rate: BuiltValueNullFieldError.checkNotNull(
              rate, r'CurrencyExchangeRateUpdate', 'rate'),
          from: from,
          to: to,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
