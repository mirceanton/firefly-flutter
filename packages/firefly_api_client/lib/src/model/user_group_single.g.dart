// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_group_single.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$UserGroupSingle extends UserGroupSingle {
  @override
  final UserGroupRead data;

  factory _$UserGroupSingle([void Function(UserGroupSingleBuilder)? updates]) =>
      (UserGroupSingleBuilder()..update(updates))._build();

  _$UserGroupSingle._({required this.data}) : super._();
  @override
  UserGroupSingle rebuild(void Function(UserGroupSingleBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  UserGroupSingleBuilder toBuilder() => UserGroupSingleBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is UserGroupSingle && data == other.data;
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
    return (newBuiltValueToStringHelper(r'UserGroupSingle')..add('data', data))
        .toString();
  }
}

class UserGroupSingleBuilder
    implements Builder<UserGroupSingle, UserGroupSingleBuilder> {
  _$UserGroupSingle? _$v;

  UserGroupReadBuilder? _data;
  UserGroupReadBuilder get data => _$this._data ??= UserGroupReadBuilder();
  set data(UserGroupReadBuilder? data) => _$this._data = data;

  UserGroupSingleBuilder() {
    UserGroupSingle._defaults(this);
  }

  UserGroupSingleBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _data = $v.data.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(UserGroupSingle other) {
    _$v = other as _$UserGroupSingle;
  }

  @override
  void update(void Function(UserGroupSingleBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  UserGroupSingle build() => _build();

  _$UserGroupSingle _build() {
    _$UserGroupSingle _$result;
    try {
      _$result = _$v ??
          _$UserGroupSingle._(
            data: data.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'data';
        data.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'UserGroupSingle', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
