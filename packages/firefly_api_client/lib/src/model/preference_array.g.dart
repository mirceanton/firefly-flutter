// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'preference_array.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$PreferenceArray extends PreferenceArray {
  @override
  final BuiltList<PreferenceRead> data;
  @override
  final Meta meta;
  @override
  final PageLink links;

  factory _$PreferenceArray([void Function(PreferenceArrayBuilder)? updates]) =>
      (PreferenceArrayBuilder()..update(updates))._build();

  _$PreferenceArray._(
      {required this.data, required this.meta, required this.links})
      : super._();
  @override
  PreferenceArray rebuild(void Function(PreferenceArrayBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  PreferenceArrayBuilder toBuilder() => PreferenceArrayBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is PreferenceArray &&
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
    return (newBuiltValueToStringHelper(r'PreferenceArray')
          ..add('data', data)
          ..add('meta', meta)
          ..add('links', links))
        .toString();
  }
}

class PreferenceArrayBuilder
    implements Builder<PreferenceArray, PreferenceArrayBuilder> {
  _$PreferenceArray? _$v;

  ListBuilder<PreferenceRead>? _data;
  ListBuilder<PreferenceRead> get data =>
      _$this._data ??= ListBuilder<PreferenceRead>();
  set data(ListBuilder<PreferenceRead>? data) => _$this._data = data;

  MetaBuilder? _meta;
  MetaBuilder get meta => _$this._meta ??= MetaBuilder();
  set meta(MetaBuilder? meta) => _$this._meta = meta;

  PageLinkBuilder? _links;
  PageLinkBuilder get links => _$this._links ??= PageLinkBuilder();
  set links(PageLinkBuilder? links) => _$this._links = links;

  PreferenceArrayBuilder() {
    PreferenceArray._defaults(this);
  }

  PreferenceArrayBuilder get _$this {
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
  void replace(PreferenceArray other) {
    _$v = other as _$PreferenceArray;
  }

  @override
  void update(void Function(PreferenceArrayBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  PreferenceArray build() => _build();

  _$PreferenceArray _build() {
    _$PreferenceArray _$result;
    try {
      _$result = _$v ??
          _$PreferenceArray._(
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
            r'PreferenceArray', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
