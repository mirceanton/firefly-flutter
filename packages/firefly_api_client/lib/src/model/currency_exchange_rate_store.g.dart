// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'currency_exchange_rate_store.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$CurrencyExchangeRateStore extends CurrencyExchangeRateStore {
  @override
  final Date date;
  @override
  final String from;
  @override
  final String to;
  @override
  final String? rate;

  factory _$CurrencyExchangeRateStore(
          [void Function(CurrencyExchangeRateStoreBuilder)? updates]) =>
      (CurrencyExchangeRateStoreBuilder()..update(updates))._build();

  _$CurrencyExchangeRateStore._(
      {required this.date, required this.from, required this.to, this.rate})
      : super._();
  @override
  CurrencyExchangeRateStore rebuild(
          void Function(CurrencyExchangeRateStoreBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  CurrencyExchangeRateStoreBuilder toBuilder() =>
      CurrencyExchangeRateStoreBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is CurrencyExchangeRateStore &&
        date == other.date &&
        from == other.from &&
        to == other.to &&
        rate == other.rate;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, date.hashCode);
    _$hash = $jc(_$hash, from.hashCode);
    _$hash = $jc(_$hash, to.hashCode);
    _$hash = $jc(_$hash, rate.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'CurrencyExchangeRateStore')
          ..add('date', date)
          ..add('from', from)
          ..add('to', to)
          ..add('rate', rate))
        .toString();
  }
}

class CurrencyExchangeRateStoreBuilder
    implements
        Builder<CurrencyExchangeRateStore, CurrencyExchangeRateStoreBuilder> {
  _$CurrencyExchangeRateStore? _$v;

  Date? _date;
  Date? get date => _$this._date;
  set date(Date? date) => _$this._date = date;

  String? _from;
  String? get from => _$this._from;
  set from(String? from) => _$this._from = from;

  String? _to;
  String? get to => _$this._to;
  set to(String? to) => _$this._to = to;

  String? _rate;
  String? get rate => _$this._rate;
  set rate(String? rate) => _$this._rate = rate;

  CurrencyExchangeRateStoreBuilder() {
    CurrencyExchangeRateStore._defaults(this);
  }

  CurrencyExchangeRateStoreBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _date = $v.date;
      _from = $v.from;
      _to = $v.to;
      _rate = $v.rate;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(CurrencyExchangeRateStore other) {
    _$v = other as _$CurrencyExchangeRateStore;
  }

  @override
  void update(void Function(CurrencyExchangeRateStoreBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  CurrencyExchangeRateStore build() => _build();

  _$CurrencyExchangeRateStore _build() {
    final _$result = _$v ??
        _$CurrencyExchangeRateStore._(
          date: BuiltValueNullFieldError.checkNotNull(
              date, r'CurrencyExchangeRateStore', 'date'),
          from: BuiltValueNullFieldError.checkNotNull(
              from, r'CurrencyExchangeRateStore', 'from'),
          to: BuiltValueNullFieldError.checkNotNull(
              to, r'CurrencyExchangeRateStore', 'to'),
          rate: rate,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
