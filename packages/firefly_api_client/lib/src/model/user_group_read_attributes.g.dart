// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_group_read_attributes.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$UserGroupReadAttributes extends UserGroupReadAttributes {
  @override
  final DateTime? createdAt;
  @override
  final DateTime? updatedAt;
  @override
  final bool? inUse;
  @override
  final bool? canSeeMembers;
  @override
  final String? title;
  @override
  final String? primaryCurrencyId;
  @override
  final String? primaryCurrencyCode;
  @override
  final String? primaryCurrencySymbol;
  @override
  final int? primaryCurrencyDecimalPlaces;
  @override
  final BuiltList<UserGroupReadMembers>? members;

  factory _$UserGroupReadAttributes(
          [void Function(UserGroupReadAttributesBuilder)? updates]) =>
      (UserGroupReadAttributesBuilder()..update(updates))._build();

  _$UserGroupReadAttributes._(
      {this.createdAt,
      this.updatedAt,
      this.inUse,
      this.canSeeMembers,
      this.title,
      this.primaryCurrencyId,
      this.primaryCurrencyCode,
      this.primaryCurrencySymbol,
      this.primaryCurrencyDecimalPlaces,
      this.members})
      : super._();
  @override
  UserGroupReadAttributes rebuild(
          void Function(UserGroupReadAttributesBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  UserGroupReadAttributesBuilder toBuilder() =>
      UserGroupReadAttributesBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is UserGroupReadAttributes &&
        createdAt == other.createdAt &&
        updatedAt == other.updatedAt &&
        inUse == other.inUse &&
        canSeeMembers == other.canSeeMembers &&
        title == other.title &&
        primaryCurrencyId == other.primaryCurrencyId &&
        primaryCurrencyCode == other.primaryCurrencyCode &&
        primaryCurrencySymbol == other.primaryCurrencySymbol &&
        primaryCurrencyDecimalPlaces == other.primaryCurrencyDecimalPlaces &&
        members == other.members;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, createdAt.hashCode);
    _$hash = $jc(_$hash, updatedAt.hashCode);
    _$hash = $jc(_$hash, inUse.hashCode);
    _$hash = $jc(_$hash, canSeeMembers.hashCode);
    _$hash = $jc(_$hash, title.hashCode);
    _$hash = $jc(_$hash, primaryCurrencyId.hashCode);
    _$hash = $jc(_$hash, primaryCurrencyCode.hashCode);
    _$hash = $jc(_$hash, primaryCurrencySymbol.hashCode);
    _$hash = $jc(_$hash, primaryCurrencyDecimalPlaces.hashCode);
    _$hash = $jc(_$hash, members.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'UserGroupReadAttributes')
          ..add('createdAt', createdAt)
          ..add('updatedAt', updatedAt)
          ..add('inUse', inUse)
          ..add('canSeeMembers', canSeeMembers)
          ..add('title', title)
          ..add('primaryCurrencyId', primaryCurrencyId)
          ..add('primaryCurrencyCode', primaryCurrencyCode)
          ..add('primaryCurrencySymbol', primaryCurrencySymbol)
          ..add('primaryCurrencyDecimalPlaces', primaryCurrencyDecimalPlaces)
          ..add('members', members))
        .toString();
  }
}

class UserGroupReadAttributesBuilder
    implements
        Builder<UserGroupReadAttributes, UserGroupReadAttributesBuilder> {
  _$UserGroupReadAttributes? _$v;

  DateTime? _createdAt;
  DateTime? get createdAt => _$this._createdAt;
  set createdAt(DateTime? createdAt) => _$this._createdAt = createdAt;

  DateTime? _updatedAt;
  DateTime? get updatedAt => _$this._updatedAt;
  set updatedAt(DateTime? updatedAt) => _$this._updatedAt = updatedAt;

  bool? _inUse;
  bool? get inUse => _$this._inUse;
  set inUse(bool? inUse) => _$this._inUse = inUse;

  bool? _canSeeMembers;
  bool? get canSeeMembers => _$this._canSeeMembers;
  set canSeeMembers(bool? canSeeMembers) =>
      _$this._canSeeMembers = canSeeMembers;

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

  String? _primaryCurrencySymbol;
  String? get primaryCurrencySymbol => _$this._primaryCurrencySymbol;
  set primaryCurrencySymbol(String? primaryCurrencySymbol) =>
      _$this._primaryCurrencySymbol = primaryCurrencySymbol;

  int? _primaryCurrencyDecimalPlaces;
  int? get primaryCurrencyDecimalPlaces => _$this._primaryCurrencyDecimalPlaces;
  set primaryCurrencyDecimalPlaces(int? primaryCurrencyDecimalPlaces) =>
      _$this._primaryCurrencyDecimalPlaces = primaryCurrencyDecimalPlaces;

  ListBuilder<UserGroupReadMembers>? _members;
  ListBuilder<UserGroupReadMembers> get members =>
      _$this._members ??= ListBuilder<UserGroupReadMembers>();
  set members(ListBuilder<UserGroupReadMembers>? members) =>
      _$this._members = members;

  UserGroupReadAttributesBuilder() {
    UserGroupReadAttributes._defaults(this);
  }

  UserGroupReadAttributesBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _createdAt = $v.createdAt;
      _updatedAt = $v.updatedAt;
      _inUse = $v.inUse;
      _canSeeMembers = $v.canSeeMembers;
      _title = $v.title;
      _primaryCurrencyId = $v.primaryCurrencyId;
      _primaryCurrencyCode = $v.primaryCurrencyCode;
      _primaryCurrencySymbol = $v.primaryCurrencySymbol;
      _primaryCurrencyDecimalPlaces = $v.primaryCurrencyDecimalPlaces;
      _members = $v.members?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(UserGroupReadAttributes other) {
    _$v = other as _$UserGroupReadAttributes;
  }

  @override
  void update(void Function(UserGroupReadAttributesBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  UserGroupReadAttributes build() => _build();

  _$UserGroupReadAttributes _build() {
    _$UserGroupReadAttributes _$result;
    try {
      _$result = _$v ??
          _$UserGroupReadAttributes._(
            createdAt: createdAt,
            updatedAt: updatedAt,
            inUse: inUse,
            canSeeMembers: canSeeMembers,
            title: title,
            primaryCurrencyId: primaryCurrencyId,
            primaryCurrencyCode: primaryCurrencyCode,
            primaryCurrencySymbol: primaryCurrencySymbol,
            primaryCurrencyDecimalPlaces: primaryCurrencyDecimalPlaces,
            members: _members?.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'members';
        _members?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'UserGroupReadAttributes', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
