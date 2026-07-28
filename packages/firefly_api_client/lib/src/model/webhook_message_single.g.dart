// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'webhook_message_single.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$WebhookMessageSingle extends WebhookMessageSingle {
  @override
  final WebhookMessageRead data;

  factory _$WebhookMessageSingle(
          [void Function(WebhookMessageSingleBuilder)? updates]) =>
      (WebhookMessageSingleBuilder()..update(updates))._build();

  _$WebhookMessageSingle._({required this.data}) : super._();
  @override
  WebhookMessageSingle rebuild(
          void Function(WebhookMessageSingleBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  WebhookMessageSingleBuilder toBuilder() =>
      WebhookMessageSingleBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is WebhookMessageSingle && data == other.data;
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
    return (newBuiltValueToStringHelper(r'WebhookMessageSingle')
          ..add('data', data))
        .toString();
  }
}

class WebhookMessageSingleBuilder
    implements Builder<WebhookMessageSingle, WebhookMessageSingleBuilder> {
  _$WebhookMessageSingle? _$v;

  WebhookMessageReadBuilder? _data;
  WebhookMessageReadBuilder get data =>
      _$this._data ??= WebhookMessageReadBuilder();
  set data(WebhookMessageReadBuilder? data) => _$this._data = data;

  WebhookMessageSingleBuilder() {
    WebhookMessageSingle._defaults(this);
  }

  WebhookMessageSingleBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _data = $v.data.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(WebhookMessageSingle other) {
    _$v = other as _$WebhookMessageSingle;
  }

  @override
  void update(void Function(WebhookMessageSingleBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  WebhookMessageSingle build() => _build();

  _$WebhookMessageSingle _build() {
    _$WebhookMessageSingle _$result;
    try {
      _$result = _$v ??
          _$WebhookMessageSingle._(
            data: data.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'data';
        data.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'WebhookMessageSingle', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
