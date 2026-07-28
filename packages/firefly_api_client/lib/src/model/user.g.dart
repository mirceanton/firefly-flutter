// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$User extends User {
  @override
  final DateTime? createdAt;
  @override
  final DateTime? updatedAt;
  @override
  final String email;
  @override
  final bool? blocked;
  @override
  final UserBlockedCodeProperty? blockedCode;
  @override
  final UserRoleProperty? role;

  factory _$User([void Function(UserBuilder)? updates]) =>
      (UserBuilder()..update(updates))._build();

  _$User._(
      {this.createdAt,
      this.updatedAt,
      required this.email,
      this.blocked,
      this.blockedCode,
      this.role})
      : super._();
  @override
  User rebuild(void Function(UserBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  UserBuilder toBuilder() => UserBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is User &&
        createdAt == other.createdAt &&
        updatedAt == other.updatedAt &&
        email == other.email &&
        blocked == other.blocked &&
        blockedCode == other.blockedCode &&
        role == other.role;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, createdAt.hashCode);
    _$hash = $jc(_$hash, updatedAt.hashCode);
    _$hash = $jc(_$hash, email.hashCode);
    _$hash = $jc(_$hash, blocked.hashCode);
    _$hash = $jc(_$hash, blockedCode.hashCode);
    _$hash = $jc(_$hash, role.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'User')
          ..add('createdAt', createdAt)
          ..add('updatedAt', updatedAt)
          ..add('email', email)
          ..add('blocked', blocked)
          ..add('blockedCode', blockedCode)
          ..add('role', role))
        .toString();
  }
}

class UserBuilder implements Builder<User, UserBuilder> {
  _$User? _$v;

  DateTime? _createdAt;
  DateTime? get createdAt => _$this._createdAt;
  set createdAt(DateTime? createdAt) => _$this._createdAt = createdAt;

  DateTime? _updatedAt;
  DateTime? get updatedAt => _$this._updatedAt;
  set updatedAt(DateTime? updatedAt) => _$this._updatedAt = updatedAt;

  String? _email;
  String? get email => _$this._email;
  set email(String? email) => _$this._email = email;

  bool? _blocked;
  bool? get blocked => _$this._blocked;
  set blocked(bool? blocked) => _$this._blocked = blocked;

  UserBlockedCodeProperty? _blockedCode;
  UserBlockedCodeProperty? get blockedCode => _$this._blockedCode;
  set blockedCode(UserBlockedCodeProperty? blockedCode) =>
      _$this._blockedCode = blockedCode;

  UserRoleProperty? _role;
  UserRoleProperty? get role => _$this._role;
  set role(UserRoleProperty? role) => _$this._role = role;

  UserBuilder() {
    User._defaults(this);
  }

  UserBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _createdAt = $v.createdAt;
      _updatedAt = $v.updatedAt;
      _email = $v.email;
      _blocked = $v.blocked;
      _blockedCode = $v.blockedCode;
      _role = $v.role;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(User other) {
    _$v = other as _$User;
  }

  @override
  void update(void Function(UserBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  User build() => _build();

  _$User _build() {
    final _$result = _$v ??
        _$User._(
          createdAt: createdAt,
          updatedAt: updatedAt,
          email: BuiltValueNullFieldError.checkNotNull(email, r'User', 'email'),
          blocked: blocked,
          blockedCode: blockedCode,
          role: role,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
