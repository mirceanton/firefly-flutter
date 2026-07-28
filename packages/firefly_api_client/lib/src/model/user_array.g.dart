// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_array.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$UserArray extends UserArray {
  @override
  final BuiltList<UserRead> data;
  @override
  final Meta meta;
  @override
  final PageLink links;

  factory _$UserArray([void Function(UserArrayBuilder)? updates]) =>
      (UserArrayBuilder()..update(updates))._build();

  _$UserArray._({required this.data, required this.meta, required this.links})
      : super._();
  @override
  UserArray rebuild(void Function(UserArrayBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  UserArrayBuilder toBuilder() => UserArrayBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is UserArray &&
        data == other.data &&
        meta == other.meta &&
        links == other.links;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, data.hashCode);
    _$hash = $jc(_$hash, meta.hashCode);
    _$hash = $jc(_$hash, links.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'UserArray')
          ..add('data', data)
          ..add('meta', meta)
          ..add('links', links))
        .toString();
  }
}

class UserArrayBuilder implements Builder<UserArray, UserArrayBuilder> {
  _$UserArray? _$v;

  ListBuilder<UserRead>? _data;
  ListBuilder<UserRead> get data => _$this._data ??= ListBuilder<UserRead>();
  set data(ListBuilder<UserRead>? data) => _$this._data = data;

  MetaBuilder? _meta;
  MetaBuilder get meta => _$this._meta ??= MetaBuilder();
  set meta(MetaBuilder? meta) => _$this._meta = meta;

  PageLinkBuilder? _links;
  PageLinkBuilder get links => _$this._links ??= PageLinkBuilder();
  set links(PageLinkBuilder? links) => _$this._links = links;

  UserArrayBuilder() {
    UserArray._defaults(this);
  }

  UserArrayBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _data = $v.data.toBuilder();
      _meta = $v.meta.toBuilder();
      _links = $v.links.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(UserArray other) {
    _$v = other as _$UserArray;
  }

  @override
  void update(void Function(UserArrayBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  UserArray build() => _build();

  _$UserArray _build() {
    _$UserArray _$result;
    try {
      _$result = _$v ??
          _$UserArray._(
            data: data.build(),
            meta: meta.build(),
            links: links.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'data';
        data.build();
        _$failedField = 'meta';
        meta.build();
        _$failedField = 'links';
        links.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'UserArray', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
