// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'webhook_read.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$WebhookRead extends WebhookRead {
  @override
  final String type;
  @override
  final String id;
  @override
  final WebhookProperties attributes;
  @override
  final ObjectLink links;

  factory _$WebhookRead([void Function(WebhookReadBuilder)? updates]) =>
      (WebhookReadBuilder()..update(updates))._build();

  _$WebhookRead._(
      {required this.type,
      required this.id,
      required this.attributes,
      required this.links})
      : super._();
  @override
  WebhookRead rebuild(void Function(WebhookReadBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  WebhookReadBuilder toBuilder() => WebhookReadBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is WebhookRead &&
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
    return (newBuiltValueToStringHelper(r'WebhookRead')
          ..add('type', type)
          ..add('id', id)
          ..add('attributes', attributes)
          ..add('links', links))
        .toString();
  }
}

class WebhookReadBuilder implements Builder<WebhookRead, WebhookReadBuilder> {
  _$WebhookRead? _$v;

  String? _type;
  String? get type => _$this._type;
  set type(String? type) => _$this._type = type;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  WebhookPropertiesBuilder? _attributes;
  WebhookPropertiesBuilder get attributes =>
      _$this._attributes ??= WebhookPropertiesBuilder();
  set attributes(WebhookPropertiesBuilder? attributes) =>
      _$this._attributes = attributes;

  ObjectLinkBuilder? _links;
  ObjectLinkBuilder get links => _$this._links ??= ObjectLinkBuilder();
  set links(ObjectLinkBuilder? links) => _$this._links = links;

  WebhookReadBuilder() {
    WebhookRead._defaults(this);
  }

  WebhookReadBuilder get _$this {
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
  void replace(WebhookRead other) {
    _$v = other as _$WebhookRead;
  }

  @override
  void update(void Function(WebhookReadBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  WebhookRead build() => _build();

  _$WebhookRead _build() {
    _$WebhookRead _$result;
    try {
      _$result = _$v ??
          _$WebhookRead._(
            type: BuiltValueNullFieldError.checkNotNull(
                type, r'WebhookRead', 'type'),
            id: BuiltValueNullFieldError.checkNotNull(id, r'WebhookRead', 'id'),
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
            r'WebhookRead', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
