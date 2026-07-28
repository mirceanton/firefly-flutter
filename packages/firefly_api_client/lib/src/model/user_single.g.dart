// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_single.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$UserSingle extends UserSingle {
  @override
  final UserRead data;

  factory _$UserSingle([void Function(UserSingleBuilder)? updates]) =>
      (UserSingleBuilder()..update(updates))._build();

  _$UserSingle._({required this.data}) : super._();
  @override
  UserSingle rebuild(void Function(UserSingleBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  UserSingleBuilder toBuilder() => UserSingleBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is UserSingle && data == other.data;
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
    return (newBuiltValueToStringHelper(r'UserSingle')..add('data', data))
        .toString();
  }
}

class UserSingleBuilder implements Builder<UserSingle, UserSingleBuilder> {
  _$UserSingle? _$v;

  UserReadBuilder? _data;
  UserReadBuilder get data => _$this._data ??= UserReadBuilder();
  set data(UserReadBuilder? data) => _$this._data = data;

  UserSingleBuilder() {
    UserSingle._defaults(this);
  }

  UserSingleBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _data = $v.data.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(UserSingle other) {
    _$v = other as _$UserSingle;
  }

  @override
  void update(void Function(UserSingleBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  UserSingle build() => _build();

  _$UserSingle _build() {
    _$UserSingle _$result;
    try {
      _$result = _$v ??
          _$UserSingle._(
            data: data.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'data';
        data.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'UserSingle', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
