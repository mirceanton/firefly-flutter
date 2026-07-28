// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'currency_single.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$CurrencySingle extends CurrencySingle {
  @override
  final CurrencyRead data;

  factory _$CurrencySingle([void Function(CurrencySingleBuilder)? updates]) =>
      (CurrencySingleBuilder()..update(updates))._build();

  _$CurrencySingle._({required this.data}) : super._();
  @override
  CurrencySingle rebuild(void Function(CurrencySingleBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  CurrencySingleBuilder toBuilder() => CurrencySingleBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is CurrencySingle && data == other.data;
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
    return (newBuiltValueToStringHelper(r'CurrencySingle')..add('data', data))
        .toString();
  }
}

class CurrencySingleBuilder
    implements Builder<CurrencySingle, CurrencySingleBuilder> {
  _$CurrencySingle? _$v;

  CurrencyReadBuilder? _data;
  CurrencyReadBuilder get data => _$this._data ??= CurrencyReadBuilder();
  set data(CurrencyReadBuilder? data) => _$this._data = data;

  CurrencySingleBuilder() {
    CurrencySingle._defaults(this);
  }

  CurrencySingleBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _data = $v.data.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(CurrencySingle other) {
    _$v = other as _$CurrencySingle;
  }

  @override
  void update(void Function(CurrencySingleBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  CurrencySingle build() => _build();

  _$CurrencySingle _build() {
    _$CurrencySingle _$result;
    try {
      _$result = _$v ??
          _$CurrencySingle._(
            data: data.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'data';
        data.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'CurrencySingle', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
