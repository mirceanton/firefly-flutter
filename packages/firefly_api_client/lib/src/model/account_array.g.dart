// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'account_array.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$AccountArray extends AccountArray {
  @override
  final BuiltList<AccountRead> data;
  @override
  final Meta meta;

  factory _$AccountArray([void Function(AccountArrayBuilder)? updates]) =>
      (AccountArrayBuilder()..update(updates))._build();

  _$AccountArray._({required this.data, required this.meta}) : super._();
  @override
  AccountArray rebuild(void Function(AccountArrayBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  AccountArrayBuilder toBuilder() => AccountArrayBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is AccountArray && data == other.data && meta == other.meta;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, data.hashCode);
    _$hash = $jc(_$hash, meta.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'AccountArray')
          ..add('data', data)
          ..add('meta', meta))
        .toString();
  }
}

class AccountArrayBuilder
    implements Builder<AccountArray, AccountArrayBuilder> {
  _$AccountArray? _$v;

  ListBuilder<AccountRead>? _data;
  ListBuilder<AccountRead> get data =>
      _$this._data ??= ListBuilder<AccountRead>();
  set data(ListBuilder<AccountRead>? data) => _$this._data = data;

  MetaBuilder? _meta;
  MetaBuilder get meta => _$this._meta ??= MetaBuilder();
  set meta(MetaBuilder? meta) => _$this._meta = meta;

  AccountArrayBuilder() {
    AccountArray._defaults(this);
  }

  AccountArrayBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _data = $v.data.toBuilder();
      _meta = $v.meta.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(AccountArray other) {
    _$v = other as _$AccountArray;
  }

  @override
  void update(void Function(AccountArrayBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  AccountArray build() => _build();

  _$AccountArray _build() {
    _$AccountArray _$result;
    try {
      _$result = _$v ??
          _$AccountArray._(
            data: data.build(),
            meta: meta.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'data';
        data.build();
        _$failedField = 'meta';
        meta.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'AccountArray', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
