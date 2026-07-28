// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'webhook_message.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$WebhookMessage extends WebhookMessage {
  @override
  final DateTime? createdAt;
  @override
  final DateTime? updatedAt;
  @override
  final bool? sent;
  @override
  final bool? errored;
  @override
  final String? webhookId;
  @override
  final String? uuid;
  @override
  final String? message;

  factory _$WebhookMessage([void Function(WebhookMessageBuilder)? updates]) =>
      (WebhookMessageBuilder()..update(updates))._build();

  _$WebhookMessage._(
      {this.createdAt,
      this.updatedAt,
      this.sent,
      this.errored,
      this.webhookId,
      this.uuid,
      this.message})
      : super._();
  @override
  WebhookMessage rebuild(void Function(WebhookMessageBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  WebhookMessageBuilder toBuilder() => WebhookMessageBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is WebhookMessage &&
        createdAt == other.createdAt &&
        updatedAt == other.updatedAt &&
        sent == other.sent &&
        errored == other.errored &&
        webhookId == other.webhookId &&
        uuid == other.uuid &&
        message == other.message;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, createdAt.hashCode);
    _$hash = $jc(_$hash, updatedAt.hashCode);
    _$hash = $jc(_$hash, sent.hashCode);
    _$hash = $jc(_$hash, errored.hashCode);
    _$hash = $jc(_$hash, webhookId.hashCode);
    _$hash = $jc(_$hash, uuid.hashCode);
    _$hash = $jc(_$hash, message.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'WebhookMessage')
          ..add('createdAt', createdAt)
          ..add('updatedAt', updatedAt)
          ..add('sent', sent)
          ..add('errored', errored)
          ..add('webhookId', webhookId)
          ..add('uuid', uuid)
          ..add('message', message))
        .toString();
  }
}

class WebhookMessageBuilder
    implements Builder<WebhookMessage, WebhookMessageBuilder> {
  _$WebhookMessage? _$v;

  DateTime? _createdAt;
  DateTime? get createdAt => _$this._createdAt;
  set createdAt(DateTime? createdAt) => _$this._createdAt = createdAt;

  DateTime? _updatedAt;
  DateTime? get updatedAt => _$this._updatedAt;
  set updatedAt(DateTime? updatedAt) => _$this._updatedAt = updatedAt;

  bool? _sent;
  bool? get sent => _$this._sent;
  set sent(bool? sent) => _$this._sent = sent;

  bool? _errored;
  bool? get errored => _$this._errored;
  set errored(bool? errored) => _$this._errored = errored;

  String? _webhookId;
  String? get webhookId => _$this._webhookId;
  set webhookId(String? webhookId) => _$this._webhookId = webhookId;

  String? _uuid;
  String? get uuid => _$this._uuid;
  set uuid(String? uuid) => _$this._uuid = uuid;

  String? _message;
  String? get message => _$this._message;
  set message(String? message) => _$this._message = message;

  WebhookMessageBuilder() {
    WebhookMessage._defaults(this);
  }

  WebhookMessageBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _createdAt = $v.createdAt;
      _updatedAt = $v.updatedAt;
      _sent = $v.sent;
      _errored = $v.errored;
      _webhookId = $v.webhookId;
      _uuid = $v.uuid;
      _message = $v.message;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(WebhookMessage other) {
    _$v = other as _$WebhookMessage;
  }

  @override
  void update(void Function(WebhookMessageBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  WebhookMessage build() => _build();

  _$WebhookMessage _build() {
    final _$result = _$v ??
        _$WebhookMessage._(
          createdAt: createdAt,
          updatedAt: updatedAt,
          sent: sent,
          errored: errored,
          webhookId: webhookId,
          uuid: uuid,
          message: message,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
