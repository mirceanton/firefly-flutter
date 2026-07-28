// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_read.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$UserRead extends UserRead {
  @override
  final String type;
  @override
  final String id;
  @override
  final User attributes;
  @override
  final ObjectLink links;

  factory _$UserRead([void Function(UserReadBuilder)? updates]) =>
      (UserReadBuilder()..update(updates))._build();

  _$UserRead._(
      {required this.type,
      required this.id,
      required this.attributes,
      required this.links})
      : super._();
  @override
  UserRead rebuild(void Function(UserReadBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  UserReadBuilder toBuilder() => UserReadBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is UserRead &&
        type == other.type &&
        id == other.id &&
        attributes == other.attributes &&
        links == other.links;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, type.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, attributes.hashCode);
    _$hash = $jc(_$hash, links.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'UserRead')
          ..add('type', type)
          ..add('id', id)
          ..add('attributes', attributes)
          ..add('links', links))
        .toString();
  }
}

class UserReadBuilder implements Builder<UserRead, UserReadBuilder> {
  _$UserRead? _$v;

  String? _type;
  String? get type => _$this._type;
  set type(String? type) => _$this._type = type;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  UserBuilder? _attributes;
  UserBuilder get attributes => _$this._attributes ??= UserBuilder();
  set attributes(UserBuilder? attributes) => _$this._attributes = attributes;

  ObjectLinkBuilder? _links;
  ObjectLinkBuilder get links => _$this._links ??= ObjectLinkBuilder();
  set links(ObjectLinkBuilder? links) => _$this._links = links;

  UserReadBuilder() {
    UserRead._defaults(this);
  }

  UserReadBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _type = $v.type;
      _id = $v.id;
      _attributes = $v.attributes.toBuilder();
      _links = $v.links.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(UserRead other) {
    _$v = other as _$UserRead;
  }

  @override
  void update(void Function(UserReadBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  UserRead build() => _build();

  _$UserRead _build() {
    _$UserRead _$result;
    try {
      _$result = _$v ??
          _$UserRead._(
            type: BuiltValueNullFieldError.checkNotNull(
                type, r'UserRead', 'type'),
            id: BuiltValueNullFieldError.checkNotNull(id, r'UserRead', 'id'),
            attributes: attributes.build(),
            links: links.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'attributes';
        attributes.build();
        _$failedField = 'links';
        links.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'UserRead', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
