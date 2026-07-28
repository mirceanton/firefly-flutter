// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'autocomplete_currency.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$AutocompleteCurrency extends AutocompleteCurrency {
  @override
  final String id;
  @override
  final String name;
  @override
  final String code;
  @override
  final String symbol;
  @override
  final int decimalPlaces;

  factory _$AutocompleteCurrency(
          [void Function(AutocompleteCurrencyBuilder)? updates]) =>
      (AutocompleteCurrencyBuilder()..update(updates))._build();

  _$AutocompleteCurrency._(
      {required this.id,
      required this.name,
      required this.code,
      required this.symbol,
      required this.decimalPlaces})
      : super._();
  @override
  AutocompleteCurrency rebuild(
          void Function(AutocompleteCurrencyBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  AutocompleteCurrencyBuilder toBuilder() =>
      AutocompleteCurrencyBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is AutocompleteCurrency &&
        id == other.id &&
        name == other.name &&
        code == other.code &&
        symbol == other.symbol &&
        decimalPlaces == other.decimalPlaces;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, code.hashCode);
    _$hash = $jc(_$hash, symbol.hashCode);
    _$hash = $jc(_$hash, decimalPlaces.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'AutocompleteCurrency')
          ..add('id', id)
          ..add('name', name)
          ..add('code', code)
          ..add('symbol', symbol)
          ..add('decimalPlaces', decimalPlaces))
        .toString();
  }
}

class AutocompleteCurrencyBuilder
    implements Builder<AutocompleteCurrency, AutocompleteCurrencyBuilder> {
  _$AutocompleteCurrency? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  String? _code;
  String? get code => _$this._code;
  set code(String? code) => _$this._code = code;

  String? _symbol;
  String? get symbol => _$this._symbol;
  set symbol(String? symbol) => _$this._symbol = symbol;

  int? _decimalPlaces;
  int? get decimalPlaces => _$this._decimalPlaces;
  set decimalPlaces(int? decimalPlaces) =>
      _$this._decimalPlaces = decimalPlaces;

  AutocompleteCurrencyBuilder() {
    AutocompleteCurrency._defaults(this);
  }

  AutocompleteCurrencyBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _name = $v.name;
      _code = $v.code;
      _symbol = $v.symbol;
      _decimalPlaces = $v.decimalPlaces;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(AutocompleteCurrency other) {
    _$v = other as _$AutocompleteCurrency;
  }

  @override
  void update(void Function(AutocompleteCurrencyBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  AutocompleteCurrency build() => _build();

  _$AutocompleteCurrency _build() {
    final _$result = _$v ??
        _$AutocompleteCurrency._(
          id: BuiltValueNullFieldError.checkNotNull(
              id, r'AutocompleteCurrency', 'id'),
          name: BuiltValueNullFieldError.checkNotNull(
              name, r'AutocompleteCurrency', 'name'),
          code: BuiltValueNullFieldError.checkNotNull(
              code, r'AutocompleteCurrency', 'code'),
          symbol: BuiltValueNullFieldError.checkNotNull(
              symbol, r'AutocompleteCurrency', 'symbol'),
          decimalPlaces: BuiltValueNullFieldError.checkNotNull(
              decimalPlaces, r'AutocompleteCurrency', 'decimalPlaces'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
