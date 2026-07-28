// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'webhook_attempt.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$WebhookAttempt extends WebhookAttempt {
  @override
  final DateTime? createdAt;
  @override
  final DateTime? updatedAt;
  @override
  final String? webhookMessageId;
  @override
  final int? statusCode;
  @override
  final String? logs;
  @override
  final String? response;

  factory _$WebhookAttempt([void Function(WebhookAttemptBuilder)? updates]) =>
      (WebhookAttemptBuilder()..update(updates))._build();

  _$WebhookAttempt._(
      {this.createdAt,
      this.updatedAt,
      this.webhookMessageId,
      this.statusCode,
      this.logs,
      this.response})
      : super._();
  @override
  WebhookAttempt rebuild(void Function(WebhookAttemptBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  WebhookAttemptBuilder toBuilder() => WebhookAttemptBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is WebhookAttempt &&
        createdAt == other.createdAt &&
        updatedAt == other.updatedAt &&
        webhookMessageId == other.webhookMessageId &&
        statusCode == other.statusCode &&
        logs == other.logs &&
        response == other.response;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, createdAt.hashCode);
    _$hash = $jc(_$hash, updatedAt.hashCode);
    _$hash = $jc(_$hash, webhookMessageId.hashCode);
    _$hash = $jc(_$hash, statusCode.hashCode);
    _$hash = $jc(_$hash, logs.hashCode);
    _$hash = $jc(_$hash, response.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'WebhookAttempt')
          ..add('createdAt', createdAt)
          ..add('updatedAt', updatedAt)
          ..add('webhookMessageId', webhookMessageId)
          ..add('statusCode', statusCode)
          ..add('logs', logs)
          ..add('response', response))
        .toString();
  }
}

class WebhookAttemptBuilder
    implements Builder<WebhookAttempt, WebhookAttemptBuilder> {
  _$WebhookAttempt? _$v;

  DateTime? _createdAt;
  DateTime? get createdAt => _$this._createdAt;
  set createdAt(DateTime? createdAt) => _$this._createdAt = createdAt;

  DateTime? _updatedAt;
  DateTime? get updatedAt => _$this._updatedAt;
  set updatedAt(DateTime? updatedAt) => _$this._updatedAt = updatedAt;

  String? _webhookMessageId;
  String? get webhookMessageId => _$this._webhookMessageId;
  set webhookMessageId(String? webhookMessageId) =>
      _$this._webhookMessageId = webhookMessageId;

  int? _statusCode;
  int? get statusCode => _$this._statusCode;
  set statusCode(int? statusCode) => _$this._statusCode = statusCode;

  String? _logs;
  String? get logs => _$this._logs;
  set logs(String? logs) => _$this._logs = logs;

  String? _response;
  String? get response => _$this._response;
  set response(String? response) => _$this._response = response;

  WebhookAttemptBuilder() {
    WebhookAttempt._defaults(this);
  }

  WebhookAttemptBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _createdAt = $v.createdAt;
      _updatedAt = $v.updatedAt;
      _webhookMessageId = $v.webhookMessageId;
      _statusCode = $v.statusCode;
      _logs = $v.logs;
      _response = $v.response;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(WebhookAttempt other) {
    _$v = other as _$WebhookAttempt;
  }

  @override
  void update(void Function(WebhookAttemptBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  WebhookAttempt build() => _build();

  _$WebhookAttempt _build() {
    final _$result = _$v ??
        _$WebhookAttempt._(
          createdAt: createdAt,
          updatedAt: updatedAt,
          webhookMessageId: webhookMessageId,
          statusCode: statusCode,
          logs: logs,
          response: response,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
