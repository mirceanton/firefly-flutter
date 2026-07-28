// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'link_type_array.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$LinkTypeArray extends LinkTypeArray {
  @override
  final BuiltList<LinkTypeRead> data;
  @override
  final Meta meta;
  @override
  final PageLink links;

  factory _$LinkTypeArray([void Function(LinkTypeArrayBuilder)? updates]) =>
      (LinkTypeArrayBuilder()..update(updates))._build();

  _$LinkTypeArray._(
      {required this.data, required this.meta, required this.links})
      : super._();
  @override
  LinkTypeArray rebuild(void Function(LinkTypeArrayBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  LinkTypeArrayBuilder toBuilder() => LinkTypeArrayBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is LinkTypeArray &&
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
    return (newBuiltValueToStringHelper(r'LinkTypeArray')
          ..add('data', data)
          ..add('meta', meta)
          ..add('links', links))
        .toString();
  }
}

class LinkTypeArrayBuilder
    implements Builder<LinkTypeArray, LinkTypeArrayBuilder> {
  _$LinkTypeArray? _$v;

  ListBuilder<LinkTypeRead>? _data;
  ListBuilder<LinkTypeRead> get data =>
      _$this._data ??= ListBuilder<LinkTypeRead>();
  set data(ListBuilder<LinkTypeRead>? data) => _$this._data = data;

  MetaBuilder? _meta;
  MetaBuilder get meta => _$this._meta ??= MetaBuilder();
  set meta(MetaBuilder? meta) => _$this._meta = meta;

  PageLinkBuilder? _links;
  PageLinkBuilder get links => _$this._links ??= PageLinkBuilder();
  set links(PageLinkBuilder? links) => _$this._links = links;

  LinkTypeArrayBuilder() {
    LinkTypeArray._defaults(this);
  }

  LinkTypeArrayBuilder get _$this {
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
  void replace(LinkTypeArray other) {
    _$v = other as _$LinkTypeArray;
  }

  @override
  void update(void Function(LinkTypeArrayBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  LinkTypeArray build() => _build();

  _$LinkTypeArray _build() {
    _$LinkTypeArray _$result;
    try {
      _$result = _$v ??
          _$LinkTypeArray._(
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
            r'LinkTypeArray', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
