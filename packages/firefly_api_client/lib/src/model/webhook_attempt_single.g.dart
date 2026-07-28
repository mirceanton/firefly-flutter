// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'webhook_attempt_single.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$WebhookAttemptSingle extends WebhookAttemptSingle {
  @override
  final WebhookAttemptRead data;

  factory _$WebhookAttemptSingle(
          [void Function(WebhookAttemptSingleBuilder)? updates]) =>
      (WebhookAttemptSingleBuilder()..update(updates))._build();

  _$WebhookAttemptSingle._({required this.data}) : super._();
  @override
  WebhookAttemptSingle rebuild(
          void Function(WebhookAttemptSingleBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  WebhookAttemptSingleBuilder toBuilder() =>
      WebhookAttemptSingleBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is WebhookAttemptSingle && data == other.data;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, data.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'WebhookAttemptSingle')
          ..add('data', data))
        .toString();
  }
}

class WebhookAttemptSingleBuilder
    implements Builder<WebhookAttemptSingle, WebhookAttemptSingleBuilder> {
  _$WebhookAttemptSingle? _$v;

  WebhookAttemptReadBuilder? _data;
  WebhookAttemptReadBuilder get data =>
      _$this._data ??= WebhookAttemptReadBuilder();
  set data(WebhookAttemptReadBuilder? data) => _$this._data = data;

  WebhookAttemptSingleBuilder() {
    WebhookAttemptSingle._defaults(this);
  }

  WebhookAttemptSingleBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _data = $v.data.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(WebhookAttemptSingle other) {
    _$v = other as _$WebhookAttemptSingle;
  }

  @override
  void update(void Function(WebhookAttemptSingleBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  WebhookAttemptSingle build() => _build();

  _$WebhookAttemptSingle _build() {
    _$WebhookAttemptSingle _$result;
    try {
      _$result = _$v ??
          _$WebhookAttemptSingle._(
            data: data.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'data';
        data.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'WebhookAttemptSingle', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
