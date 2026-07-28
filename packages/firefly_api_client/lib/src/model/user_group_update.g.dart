// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_group_update.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$UserGroupUpdate extends UserGroupUpdate {
  @override
  final String title;
  @override
  final String? primaryCurrencyId;
  @override
  final String? primaryCurrencyCode;

  factory _$UserGroupUpdate([void Function(UserGroupUpdateBuilder)? updates]) =>
      (UserGroupUpdateBuilder()..update(updates))._build();

  _$UserGroupUpdate._(
      {required this.title, this.primaryCurrencyId, this.primaryCurrencyCode})
      : super._();
  @override
  UserGroupUpdate rebuild(void Function(UserGroupUpdateBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  UserGroupUpdateBuilder toBuilder() => UserGroupUpdateBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is UserGroupUpdate &&
        title == other.title &&
        primaryCurrencyId == other.primaryCurrencyId &&
        primaryCurrencyCode == other.primaryCurrencyCode;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, title.hashCode);
    _$hash = $jc(_$hash, primaryCurrencyId.hashCode);
    _$hash = $jc(_$hash, primaryCurrencyCode.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'UserGroupUpdate')
          ..add('title', title)
          ..add('primaryCurrencyId', primaryCurrencyId)
          ..add('primaryCurrencyCode', primaryCurrencyCode))
        .toString();
  }
}

class UserGroupUpdateBuilder
    implements Builder<UserGroupUpdate, UserGroupUpdateBuilder> {
  _$UserGroupUpdate? _$v;

  String? _title;
  String? get title => _$this._title;
  set title(String? title) => _$this._title = title;

  String? _primaryCurrencyId;
  String? get primaryCurrencyId => _$this._primaryCurrencyId;
  set primaryCurrencyId(String? primaryCurrencyId) =>
      _$this._primaryCurrencyId = primaryCurrencyId;

  String? _primaryCurrencyCode;
  String? get primaryCurrencyCode => _$this._primaryCurrencyCode;
  set primaryCurrencyCode(String? primaryCurrencyCode) =>
      _$this._primaryCurrencyCode = primaryCurrencyCode;

  UserGroupUpdateBuilder() {
    UserGroupUpdate._defaults(this);
  }

  UserGroupUpdateBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _title = $v.title;
      _primaryCurrencyId = $v.primaryCurrencyId;
      _primaryCurrencyCode = $v.primaryCurrencyCode;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(UserGroupUpdate other) {
    _$v = other as _$UserGroupUpdate;
  }

  @override
  void update(void Function(UserGroupUpdateBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  UserGroupUpdate build() => _build();

  _$UserGroupUpdate _build() {
    final _$result = _$v ??
        _$UserGroupUpdate._(
          title: BuiltValueNullFieldError.checkNotNull(
              title, r'UserGroupUpdate', 'title'),
          primaryCurrencyId: primaryCurrencyId,
          primaryCurrencyCode: primaryCurrencyCode,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
