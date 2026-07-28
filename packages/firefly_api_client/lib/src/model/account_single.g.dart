// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'account_single.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$AccountSingle extends AccountSingle {
  @override
  final AccountRead data;

  factory _$AccountSingle([void Function(AccountSingleBuilder)? updates]) =>
      (AccountSingleBuilder()..update(updates))._build();

  _$AccountSingle._({required this.data}) : super._();
  @override
  AccountSingle rebuild(void Function(AccountSingleBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  AccountSingleBuilder toBuilder() => AccountSingleBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is AccountSingle && data == other.data;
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
    return (newBuiltValueToStringHelper(r'AccountSingle')..add('data', data))
        .toString();
  }
}

class AccountSingleBuilder
    implements Builder<AccountSingle, AccountSingleBuilder> {
  _$AccountSingle? _$v;

  AccountReadBuilder? _data;
  AccountReadBuilder get data => _$this._data ??= AccountReadBuilder();
  set data(AccountReadBuilder? data) => _$this._data = data;

  AccountSingleBuilder() {
    AccountSingle._defaults(this);
  }

  AccountSingleBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _data = $v.data.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(AccountSingle other) {
    _$v = other as _$AccountSingle;
  }

  @override
  void update(void Function(AccountSingleBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  AccountSingle build() => _build();

  _$AccountSingle _build() {
    _$AccountSingle _$result;
    try {
      _$result = _$v ??
          _$AccountSingle._(
            data: data.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'data';
        data.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'AccountSingle', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
