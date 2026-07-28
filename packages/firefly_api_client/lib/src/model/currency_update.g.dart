// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'currency_update.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$CurrencyUpdate extends CurrencyUpdate {
  @override
  final bool? enabled;
  @override
  final bool? primary;
  @override
  final String? code;
  @override
  final String? name;
  @override
  final String? symbol;
  @override
  final int? decimalPlaces;

  factory _$CurrencyUpdate([void Function(CurrencyUpdateBuilder)? updates]) =>
      (CurrencyUpdateBuilder()..update(updates))._build();

  _$CurrencyUpdate._(
      {this.enabled,
      this.primary,
      this.code,
      this.name,
      this.symbol,
      this.decimalPlaces})
      : super._();
  @override
  CurrencyUpdate rebuild(void Function(CurrencyUpdateBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  CurrencyUpdateBuilder toBuilder() => CurrencyUpdateBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is CurrencyUpdate &&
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
    return (newBuiltValueToStringHelper(r'CurrencyUpdate')
          ..add('enabled', enabled)
          ..add('primary', primary)
          ..add('code', code)
          ..add('name', name)
          ..add('symbol', symbol)
          ..add('decimalPlaces', decimalPlaces))
        .toString();
  }
}

class CurrencyUpdateBuilder
    implements Builder<CurrencyUpdate, CurrencyUpdateBuilder> {
  _$CurrencyUpdate? _$v;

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

  CurrencyUpdateBuilder() {
    CurrencyUpdate._defaults(this);
  }

  CurrencyUpdateBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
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
  void replace(CurrencyUpdate other) {
    _$v = other as _$CurrencyUpdate;
  }

  @override
  void update(void Function(CurrencyUpdateBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  CurrencyUpdate build() => _build();

  _$CurrencyUpdate _build() {
    final _$result = _$v ??
        _$CurrencyUpdate._(
          enabled: enabled,
          primary: primary,
          code: code,
          name: name,
          symbol: symbol,
          decimalPlaces: decimalPlaces,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
