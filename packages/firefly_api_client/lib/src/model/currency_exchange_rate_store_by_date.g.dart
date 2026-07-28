// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'currency_exchange_rate_store_by_date.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$CurrencyExchangeRateStoreByDate
    extends CurrencyExchangeRateStoreByDate {
  @override
  final String from;
  @override
  final BuiltMap<String, String> rates;

  factory _$CurrencyExchangeRateStoreByDate(
          [void Function(CurrencyExchangeRateStoreByDateBuilder)? updates]) =>
      (CurrencyExchangeRateStoreByDateBuilder()..update(updates))._build();

  _$CurrencyExchangeRateStoreByDate._({required this.from, required this.rates})
      : super._();
  @override
  CurrencyExchangeRateStoreByDate rebuild(
          void Function(CurrencyExchangeRateStoreByDateBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  CurrencyExchangeRateStoreByDateBuilder toBuilder() =>
      CurrencyExchangeRateStoreByDateBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is CurrencyExchangeRateStoreByDate &&
        from == other.from &&
        rates == other.rates;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, from.hashCode);
    _$hash = $jc(_$hash, rates.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'CurrencyExchangeRateStoreByDate')
          ..add('from', from)
          ..add('rates', rates))
        .toString();
  }
}

class CurrencyExchangeRateStoreByDateBuilder
    implements
        Builder<CurrencyExchangeRateStoreByDate,
            CurrencyExchangeRateStoreByDateBuilder> {
  _$CurrencyExchangeRateStoreByDate? _$v;

  String? _from;
  String? get from => _$this._from;
  set from(String? from) => _$this._from = from;

  MapBuilder<String, String>? _rates;
  MapBuilder<String, String> get rates =>
      _$this._rates ??= MapBuilder<String, String>();
  set rates(MapBuilder<String, String>? rates) => _$this._rates = rates;

  CurrencyExchangeRateStoreByDateBuilder() {
    CurrencyExchangeRateStoreByDate._defaults(this);
  }

  CurrencyExchangeRateStoreByDateBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _from = $v.from;
      _rates = $v.rates.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(CurrencyExchangeRateStoreByDate other) {
    _$v = other as _$CurrencyExchangeRateStoreByDate;
  }

  @override
  void update(void Function(CurrencyExchangeRateStoreByDateBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  CurrencyExchangeRateStoreByDate build() => _build();

  _$CurrencyExchangeRateStoreByDate _build() {
    _$CurrencyExchangeRateStoreByDate _$result;
    try {
      _$result = _$v ??
          _$CurrencyExchangeRateStoreByDate._(
            from: BuiltValueNullFieldError.checkNotNull(
                from, r'CurrencyExchangeRateStoreByDate', 'from'),
            rates: rates.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'rates';
        rates.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'CurrencyExchangeRateStoreByDate', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
