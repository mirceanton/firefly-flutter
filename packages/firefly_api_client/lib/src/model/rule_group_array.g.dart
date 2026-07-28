// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rule_group_array.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$RuleGroupArray extends RuleGroupArray {
  @override
  final BuiltList<RuleGroupRead> data;
  @override
  final Meta meta;
  @override
  final PageLink links;

  factory _$RuleGroupArray([void Function(RuleGroupArrayBuilder)? updates]) =>
      (RuleGroupArrayBuilder()..update(updates))._build();

  _$RuleGroupArray._(
      {required this.data, required this.meta, required this.links})
      : super._();
  @override
  RuleGroupArray rebuild(void Function(RuleGroupArrayBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  RuleGroupArrayBuilder toBuilder() => RuleGroupArrayBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is RuleGroupArray &&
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
    return (newBuiltValueToStringHelper(r'RuleGroupArray')
          ..add('data', data)
          ..add('meta', meta)
          ..add('links', links))
        .toString();
  }
}

class RuleGroupArrayBuilder
    implements Builder<RuleGroupArray, RuleGroupArrayBuilder> {
  _$RuleGroupArray? _$v;

  ListBuilder<RuleGroupRead>? _data;
  ListBuilder<RuleGroupRead> get data =>
      _$this._data ??= ListBuilder<RuleGroupRead>();
  set data(ListBuilder<RuleGroupRead>? data) => _$this._data = data;

  MetaBuilder? _meta;
  MetaBuilder get meta => _$this._meta ??= MetaBuilder();
  set meta(MetaBuilder? meta) => _$this._meta = meta;

  PageLinkBuilder? _links;
  PageLinkBuilder get links => _$this._links ??= PageLinkBuilder();
  set links(PageLinkBuilder? links) => _$this._links = links;

  RuleGroupArrayBuilder() {
    RuleGroupArray._defaults(this);
  }

  RuleGroupArrayBuilder get _$this {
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
  void replace(RuleGroupArray other) {
    _$v = other as _$RuleGroupArray;
  }

  @override
  void update(void Function(RuleGroupArrayBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  RuleGroupArray build() => _build();

  _$RuleGroupArray _build() {
    _$RuleGroupArray _$result;
    try {
      _$result = _$v ??
          _$RuleGroupArray._(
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
            r'RuleGroupArray', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
