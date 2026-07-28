// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'piggy_bank_single.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$PiggyBankSingle extends PiggyBankSingle {
  @override
  final PiggyBankRead data;

  factory _$PiggyBankSingle([void Function(PiggyBankSingleBuilder)? updates]) =>
      (PiggyBankSingleBuilder()..update(updates))._build();

  _$PiggyBankSingle._({required this.data}) : super._();
  @override
  PiggyBankSingle rebuild(void Function(PiggyBankSingleBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  PiggyBankSingleBuilder toBuilder() => PiggyBankSingleBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is PiggyBankSingle && data == other.data;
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
    return (newBuiltValueToStringHelper(r'PiggyBankSingle')..add('data', data))
        .toString();
  }
}

class PiggyBankSingleBuilder
    implements Builder<PiggyBankSingle, PiggyBankSingleBuilder> {
  _$PiggyBankSingle? _$v;

  PiggyBankReadBuilder? _data;
  PiggyBankReadBuilder get data => _$this._data ??= PiggyBankReadBuilder();
  set data(PiggyBankReadBuilder? data) => _$this._data = data;

  PiggyBankSingleBuilder() {
    PiggyBankSingle._defaults(this);
  }

  PiggyBankSingleBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _data = $v.data.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(PiggyBankSingle other) {
    _$v = other as _$PiggyBankSingle;
  }

  @override
  void update(void Function(PiggyBankSingleBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  PiggyBankSingle build() => _build();

  _$PiggyBankSingle _build() {
    _$PiggyBankSingle _$result;
    try {
      _$result = _$v ??
          _$PiggyBankSingle._(
            data: data.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'data';
        data.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'PiggyBankSingle', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
