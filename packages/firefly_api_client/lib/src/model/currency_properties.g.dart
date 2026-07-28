// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'currency_properties.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$CurrencyProperties extends CurrencyProperties {
  @override
  final DateTime? createdAt;
  @override
  final DateTime? updatedAt;
  @override
  final bool? enabled;
  @override
  final bool? primary;
  @override
  final String code;
  @override
  final String name;
  @override
  final String symbol;
  @override
  final int? decimalPlaces;

  factory _$CurrencyProperties(
          [void Function(CurrencyPropertiesBuilder)? updates]) =>
      (CurrencyPropertiesBuilder()..update(updates))._build();

  _$CurrencyProperties._(
      {this.createdAt,
      this.updatedAt,
      this.enabled,
      this.primary,
      required this.code,
      required this.name,
      required this.symbol,
      this.decimalPlaces})
      : super._();
  @override
  CurrencyProperties rebuild(
          void Function(CurrencyPropertiesBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  CurrencyPropertiesBuilder toBuilder() =>
      CurrencyPropertiesBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is CurrencyProperties &&
        createdAt == other.createdAt &&
        updatedAt == other.updatedAt &&
        enabled == other.enabled &&
        primary == other.primary &&
        code == other.code &&
        name == other.name &&
        symbol == other.symbol &&
        decimalPlaces == other.decimalPlaces;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, createdAt.hashCode);
    _$hash = $jc(_$hash, updatedAt.hashCode);
    _$hash = $jc(_$hash, enabled.hashCode);
    _$hash = $jc(_$hash, primary.hashCode);
    _$hash = $jc(_$hash, code.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, symbol.hashCode);
    _$hash = $jc(_$hash, decimalPlaces.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'CurrencyProperties')
          ..add('createdAt', createdAt)
          ..add('updatedAt', updatedAt)
          ..add('enabled', enabled)
          ..add('primary', primary)
          ..add('code', code)
          ..add('name', name)
          ..add('symbol', symbol)
          ..add('decimalPlaces', decimalPlaces))
        .toString();
  }
}

class CurrencyPropertiesBuilder
    implements Builder<CurrencyProperties, CurrencyPropertiesBuilder> {
  _$CurrencyProperties? _$v;

  DateTime? _createdAt;
  DateTime? get createdAt => _$this._createdAt;
  set createdAt(DateTime? createdAt) => _$this._createdAt = createdAt;

  DateTime? _updatedAt;
  DateTime? get updatedAt => _$this._updatedAt;
  set updatedAt(DateTime? updatedAt) => _$this._updatedAt = updatedAt;

  bool? _enabled;
  bool? get enabled => _$this._enabled;
  set enabled(bool? enabled) => _$this._enabled = enabled;

  bool? _primary;
  bool? get primary => _$this._primary;
  set primary(bool? primary) => _$this._primary = primary;

  String? _code;
  String? get code => _$this._code;
  set code(String? code) => _$this._code = code;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  String? _symbol;
  String? get symbol => _$this._symbol;
  set symbol(String? symbol) => _$this._symbol = symbol;

  int? _decimalPlaces;
  int? get decimalPlaces => _$this._decimalPlaces;
  set decimalPlaces(int? decimalPlaces) =>
      _$this._decimalPlaces = decimalPlaces;

  CurrencyPropertiesBuilder() {
    CurrencyProperties._defaults(this);
  }

  CurrencyPropertiesBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _createdAt = $v.createdAt;
      _updatedAt = $v.updatedAt;
      _enabled = $v.enabled;
      _primary = $v.primary;
      _code = $v.code;
      _name = $v.name;
      _symbol = $v.symbol;
      _decimalPlaces = $v.decimalPlaces;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(CurrencyProperties other) {
    _$v = other as _$CurrencyProperties;
  }

  @override
  void update(void Function(CurrencyPropertiesBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  CurrencyProperties build() => _build();

  _$CurrencyProperties _build() {
    final _$result = _$v ??
        _$CurrencyProperties._(
          createdAt: createdAt,
          updatedAt: updatedAt,
          enabled: enabled,
          primary: primary,
          code: BuiltValueNullFieldError.checkNotNull(
              code, r'CurrencyProperties', 'code'),
          name: BuiltValueNullFieldError.checkNotNull(
              name, r'CurrencyProperties', 'name'),
          symbol: BuiltValueNullFieldError.checkNotNull(
              symbol, r'CurrencyProperties', 'symbol'),
          decimalPlaces: decimalPlaces,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
