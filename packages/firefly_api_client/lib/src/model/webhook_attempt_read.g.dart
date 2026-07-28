// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'webhook_attempt_read.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$WebhookAttemptRead extends WebhookAttemptRead {
  @override
  final String type;
  @override
  final String id;
  @override
  final WebhookAttempt attributes;

  factory _$WebhookAttemptRead(
          [void Function(WebhookAttemptReadBuilder)? updates]) =>
      (WebhookAttemptReadBuilder()..update(updates))._build();

  _$WebhookAttemptRead._(
      {required this.type, required this.id, required this.attributes})
      : super._();
  @override
  WebhookAttemptRead rebuild(
          void Function(WebhookAttemptReadBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  WebhookAttemptReadBuilder toBuilder() =>
      WebhookAttemptReadBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is WebhookAttemptRead &&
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
    return (newBuiltValueToStringHelper(r'WebhookAttemptRead')
          ..add('type', type)
          ..add('id', id)
          ..add('attributes', attributes))
        .toString();
  }
}

class WebhookAttemptReadBuilder
    implements Builder<WebhookAttemptRead, WebhookAttemptReadBuilder> {
  _$WebhookAttemptRead? _$v;

  String? _type;
  String? get type => _$this._type;
  set type(String? type) => _$this._type = type;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  WebhookAttemptBuilder? _attributes;
  WebhookAttemptBuilder get attributes =>
      _$this._attributes ??= WebhookAttemptBuilder();
  set attributes(WebhookAttemptBuilder? attributes) =>
      _$this._attributes = attributes;

  WebhookAttemptReadBuilder() {
    WebhookAttemptRead._defaults(this);
  }

  WebhookAttemptReadBuilder get _$this {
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
  void replace(WebhookAttemptRead other) {
    _$v = other as _$WebhookAttemptRead;
  }

  @override
  void update(void Function(WebhookAttemptReadBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  WebhookAttemptRead build() => _build();

  _$WebhookAttemptRead _build() {
    _$WebhookAttemptRead _$result;
    try {
      _$result = _$v ??
          _$WebhookAttemptRead._(
            type: BuiltValueNullFieldError.checkNotNull(
                type, r'WebhookAttemptRead', 'type'),
            id: BuiltValueNullFieldError.checkNotNull(
                id, r'WebhookAttemptRead', 'id'),
            attributes: attributes.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'attributes';
        attributes.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'WebhookAttemptRead', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
