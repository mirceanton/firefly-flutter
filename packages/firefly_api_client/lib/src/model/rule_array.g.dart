// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rule_array.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$RuleArray extends RuleArray {
  @override
  final BuiltList<RuleRead> data;
  @override
  final Meta meta;
  @override
  final PageLink links;

  factory _$RuleArray([void Function(RuleArrayBuilder)? updates]) =>
      (RuleArrayBuilder()..update(updates))._build();

  _$RuleArray._({required this.data, required this.meta, required this.links})
      : super._();
  @override
  RuleArray rebuild(void Function(RuleArrayBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  RuleArrayBuilder toBuilder() => RuleArrayBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is RuleArray &&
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
    return (newBuiltValueToStringHelper(r'RuleArray')
          ..add('data', data)
          ..add('meta', meta)
          ..add('links', links))
        .toString();
  }
}

class RuleArrayBuilder implements Builder<RuleArray, RuleArrayBuilder> {
  _$RuleArray? _$v;

  ListBuilder<RuleRead>? _data;
  ListBuilder<RuleRead> get data => _$this._data ??= ListBuilder<RuleRead>();
  set data(ListBuilder<RuleRead>? data) => _$this._data = data;

  MetaBuilder? _meta;
  MetaBuilder get meta => _$this._meta ??= MetaBuilder();
  set meta(MetaBuilder? meta) => _$this._meta = meta;

  PageLinkBuilder? _links;
  PageLinkBuilder get links => _$this._links ??= PageLinkBuilder();
  set links(PageLinkBuilder? links) => _$this._links = links;

  RuleArrayBuilder() {
    RuleArray._defaults(this);
  }

  RuleArrayBuilder get _$this {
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
  void replace(RuleArray other) {
    _$v = other as _$RuleArray;
  }

  @override
  void update(void Function(RuleArrayBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  RuleArray build() => _build();

  _$RuleArray _build() {
    _$RuleArray _$result;
    try {
      _$result = _$v ??
          _$RuleArray._(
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
            r'RuleArray', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
