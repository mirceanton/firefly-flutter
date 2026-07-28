// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'autocomplete_currency_code.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$AutocompleteCurrencyCode extends AutocompleteCurrencyCode {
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

  factory _$AutocompleteCurrencyCode(
          [void Function(AutocompleteCurrencyCodeBuilder)? updates]) =>
      (AutocompleteCurrencyCodeBuilder()..update(updates))._build();

  _$AutocompleteCurrencyCode._(
      {required this.id,
      required this.name,
      required this.code,
      required this.symbol,
      required this.decimalPlaces})
      : super._();
  @override
  AutocompleteCurrencyCode rebuild(
          void Function(AutocompleteCurrencyCodeBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  AutocompleteCurrencyCodeBuilder toBuilder() =>
      AutocompleteCurrencyCodeBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is AutocompleteCurrencyCode &&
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
    return (newBuiltValueToStringHelper(r'AutocompleteCurrencyCode')
          ..add('id', id)
          ..add('name', name)
          ..add('code', code)
          ..add('symbol', symbol)
          ..add('decimalPlaces', decimalPlaces))
        .toString();
  }
}

class AutocompleteCurrencyCodeBuilder
    implements
        Builder<AutocompleteCurrencyCode, AutocompleteCurrencyCodeBuilder> {
  _$AutocompleteCurrencyCode? _$v;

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

  AutocompleteCurrencyCodeBuilder() {
    AutocompleteCurrencyCode._defaults(this);
  }

  AutocompleteCurrencyCodeBuilder get _$this {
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
  void replace(AutocompleteCurrencyCode other) {
    _$v = other as _$AutocompleteCurrencyCode;
  }

  @override
  void update(void Function(AutocompleteCurrencyCodeBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  AutocompleteCurrencyCode build() => _build();

  _$AutocompleteCurrencyCode _build() {
    final _$result = _$v ??
        _$AutocompleteCurrencyCode._(
          id: BuiltValueNullFieldError.checkNotNull(
              id, r'AutocompleteCurrencyCode', 'id'),
          name: BuiltValueNullFieldError.checkNotNull(
              name, r'AutocompleteCurrencyCode', 'name'),
          code: BuiltValueNullFieldError.checkNotNull(
              code, r'AutocompleteCurrencyCode', 'code'),
          symbol: BuiltValueNullFieldError.checkNotNull(
              symbol, r'AutocompleteCurrencyCode', 'symbol'),
          decimalPlaces: BuiltValueNullFieldError.checkNotNull(
              decimalPlaces, r'AutocompleteCurrencyCode', 'decimalPlaces'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
