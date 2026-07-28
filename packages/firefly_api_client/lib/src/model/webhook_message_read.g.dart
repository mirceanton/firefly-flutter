// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'webhook_message_read.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$WebhookMessageRead extends WebhookMessageRead {
  @override
  final String type;
  @override
  final String id;
  @override
  final WebhookMessage attributes;

  factory _$WebhookMessageRead(
          [void Function(WebhookMessageReadBuilder)? updates]) =>
      (WebhookMessageReadBuilder()..update(updates))._build();

  _$WebhookMessageRead._(
      {required this.type, required this.id, required this.attributes})
      : super._();
  @override
  WebhookMessageRead rebuild(
          void Function(WebhookMessageReadBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  WebhookMessageReadBuilder toBuilder() =>
      WebhookMessageReadBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is WebhookMessageRead &&
        type == other.type &&
        id == other.id &&
        attributes == other.attributes;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, type.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, attributes.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'WebhookMessageRead')
          ..add('type', type)
          ..add('id', id)
          ..add('attributes', attributes))
        .toString();
  }
}

class WebhookMessageReadBuilder
    implements Builder<WebhookMessageRead, WebhookMessageReadBuilder> {
  _$WebhookMessageRead? _$v;

  String? _type;
  String? get type => _$this._type;
  set type(String? type) => _$this._type = type;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  WebhookMessageBuilder? _attributes;
  WebhookMessageBuilder get attributes =>
      _$this._attributes ??= WebhookMessageBuilder();
  set attributes(WebhookMessageBuilder? attributes) =>
      _$this._attributes = attributes;

  WebhookMessageReadBuilder() {
    WebhookMessageRead._defaults(this);
  }

  WebhookMessageReadBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _type = $v.type;
      _id = $v.id;
      _attributes = $v.attributes.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(WebhookMessageRead other) {
    _$v = other as _$WebhookMessageRead;
  }

  @override
  void update(void Function(WebhookMessageReadBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  WebhookMessageRead build() => _build();

  _$WebhookMessageRead _build() {
    _$WebhookMessageRead _$result;
    try {
      _$result = _$v ??
          _$WebhookMessageRead._(
            type: BuiltValueNullFieldError.checkNotNull(
                type, r'WebhookMessageRead', 'type'),
            id: BuiltValueNullFieldError.checkNotNull(
                id, r'WebhookMessageRead', 'id'),
            attributes: attributes.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'attributes';
        attributes.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'WebhookMessageRead', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
