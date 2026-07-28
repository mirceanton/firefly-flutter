// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_group_read_members.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$UserGroupReadMembers extends UserGroupReadMembers {
  @override
  final String? userId;
  @override
  final String? userEmail;
  @override
  final bool? you;
  @override
  final BuiltSet<UserGroupReadRole>? roles;

  factory _$UserGroupReadMembers(
          [void Function(UserGroupReadMembersBuilder)? updates]) =>
      (UserGroupReadMembersBuilder()..update(updates))._build();

  _$UserGroupReadMembers._({this.userId, this.userEmail, this.you, this.roles})
      : super._();
  @override
  UserGroupReadMembers rebuild(
          void Function(UserGroupReadMembersBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  UserGroupReadMembersBuilder toBuilder() =>
      UserGroupReadMembersBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is UserGroupReadMembers &&
        userId == other.userId &&
        userEmail == other.userEmail &&
        you == other.you &&
        roles == other.roles;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, userId.hashCode);
    _$hash = $jc(_$hash, userEmail.hashCode);
    _$hash = $jc(_$hash, you.hashCode);
    _$hash = $jc(_$hash, roles.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'UserGroupReadMembers')
          ..add('userId', userId)
          ..add('userEmail', userEmail)
          ..add('you', you)
          ..add('roles', roles))
        .toString();
  }
}

class UserGroupReadMembersBuilder
    implements Builder<UserGroupReadMembers, UserGroupReadMembersBuilder> {
  _$UserGroupReadMembers? _$v;

  String? _userId;
  String? get userId => _$this._userId;
  set userId(String? userId) => _$this._userId = userId;

  String? _userEmail;
  String? get userEmail => _$this._userEmail;
  set userEmail(String? userEmail) => _$this._userEmail = userEmail;

  bool? _you;
  bool? get you => _$this._you;
  set you(bool? you) => _$this._you = you;

  SetBuilder<UserGroupReadRole>? _roles;
  SetBuilder<UserGroupReadRole> get roles =>
      _$this._roles ??= SetBuilder<UserGroupReadRole>();
  set roles(SetBuilder<UserGroupReadRole>? roles) => _$this._roles = roles;

  UserGroupReadMembersBuilder() {
    UserGroupReadMembers._defaults(this);
  }

  UserGroupReadMembersBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _userId = $v.userId;
      _userEmail = $v.userEmail;
      _you = $v.you;
      _roles = $v.roles?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(UserGroupReadMembers other) {
    _$v = other as _$UserGroupReadMembers;
  }

  @override
  void update(void Function(UserGroupReadMembersBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  UserGroupReadMembers build() => _build();

  _$UserGroupReadMembers _build() {
    _$UserGroupReadMembers _$result;
    try {
      _$result = _$v ??
          _$UserGroupReadMembers._(
            userId: userId,
            userEmail: userEmail,
            you: you,
            roles: _roles?.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'roles';
        _roles?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'UserGroupReadMembers', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
