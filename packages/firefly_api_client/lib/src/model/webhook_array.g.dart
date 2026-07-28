// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'webhook_array.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$WebhookArray extends WebhookArray {
  @override
  final BuiltList<WebhookRead> data;
  @override
  final Meta meta;
  @override
  final PageLink links;

  factory _$WebhookArray([void Function(WebhookArrayBuilder)? updates]) =>
      (WebhookArrayBuilder()..update(updates))._build();

  _$WebhookArray._(
      {required this.data, required this.meta, required this.links})
      : super._();
  @override
  WebhookArray rebuild(void Function(WebhookArrayBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  WebhookArrayBuilder toBuilder() => WebhookArrayBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is WebhookArray &&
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
    return (newBuiltValueToStringHelper(r'WebhookArray')
          ..add('data', data)
          ..add('meta', meta)
          ..add('links', links))
        .toString();
  }
}

class WebhookArrayBuilder
    implements Builder<WebhookArray, WebhookArrayBuilder> {
  _$WebhookArray? _$v;

  ListBuilder<WebhookRead>? _data;
  ListBuilder<WebhookRead> get data =>
      _$this._data ??= ListBuilder<WebhookRead>();
  set data(ListBuilder<WebhookRead>? data) => _$this._data = data;

  MetaBuilder? _meta;
  MetaBuilder get meta => _$this._meta ??= MetaBuilder();
  set meta(MetaBuilder? meta) => _$this._meta = meta;

  PageLinkBuilder? _links;
  PageLinkBuilder get links => _$this._links ??= PageLinkBuilder();
  set links(PageLinkBuilder? links) => _$this._links = links;

  WebhookArrayBuilder() {
    WebhookArray._defaults(this);
  }

  WebhookArrayBuilder get _$this {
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
  void replace(WebhookArray other) {
    _$v = other as _$WebhookArray;
  }

  @override
  void update(void Function(WebhookArrayBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  WebhookArray build() => _build();

  _$WebhookArray _build() {
    _$WebhookArray _$result;
    try {
      _$result = _$v ??
          _$WebhookArray._(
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
            r'WebhookArray', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
