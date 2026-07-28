// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tag_array.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$TagArray extends TagArray {
  @override
  final BuiltList<TagRead> data;
  @override
  final Meta meta;
  @override
  final PageLink links;

  factory _$TagArray([void Function(TagArrayBuilder)? updates]) =>
      (TagArrayBuilder()..update(updates))._build();

  _$TagArray._({required this.data, required this.meta, required this.links})
      : super._();
  @override
  TagArray rebuild(void Function(TagArrayBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  TagArrayBuilder toBuilder() => TagArrayBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is TagArray &&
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
    return (newBuiltValueToStringHelper(r'TagArray')
          ..add('data', data)
          ..add('meta', meta)
          ..add('links', links))
        .toString();
  }
}

class TagArrayBuilder implements Builder<TagArray, TagArrayBuilder> {
  _$TagArray? _$v;

  ListBuilder<TagRead>? _data;
  ListBuilder<TagRead> get data => _$this._data ??= ListBuilder<TagRead>();
  set data(ListBuilder<TagRead>? data) => _$this._data = data;

  MetaBuilder? _meta;
  MetaBuilder get meta => _$this._meta ??= MetaBuilder();
  set meta(MetaBuilder? meta) => _$this._meta = meta;

  PageLinkBuilder? _links;
  PageLinkBuilder get links => _$this._links ??= PageLinkBuilder();
  set links(PageLinkBuilder? links) => _$this._links = links;

  TagArrayBuilder() {
    TagArray._defaults(this);
  }

  TagArrayBuilder get _$this {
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
  void replace(TagArray other) {
    _$v = other as _$TagArray;
  }

  @override
  void update(void Function(TagArrayBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  TagArray build() => _build();

  _$TagArray _build() {
    _$TagArray _$result;
    try {
      _$result = _$v ??
          _$TagArray._(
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
            r'TagArray', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
