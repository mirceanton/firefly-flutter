// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'webhook_single.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$WebhookSingle extends WebhookSingle {
  @override
  final WebhookRead data;

  factory _$WebhookSingle([void Function(WebhookSingleBuilder)? updates]) =>
      (WebhookSingleBuilder()..update(updates))._build();

  _$WebhookSingle._({required this.data}) : super._();
  @override
  WebhookSingle rebuild(void Function(WebhookSingleBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  WebhookSingleBuilder toBuilder() => WebhookSingleBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is WebhookSingle && data == other.data;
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
    return (newBuiltValueToStringHelper(r'WebhookSingle')..add('data', data))
        .toString();
  }
}

class WebhookSingleBuilder
    implements Builder<WebhookSingle, WebhookSingleBuilder> {
  _$WebhookSingle? _$v;

  WebhookReadBuilder? _data;
  WebhookReadBuilder get data => _$this._data ??= WebhookReadBuilder();
  set data(WebhookReadBuilder? data) => _$this._data = data;

  WebhookSingleBuilder() {
    WebhookSingle._defaults(this);
  }

  WebhookSingleBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _data = $v.data.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(WebhookSingle other) {
    _$v = other as _$WebhookSingle;
  }

  @override
  void update(void Function(WebhookSingleBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  WebhookSingle build() => _build();

  _$WebhookSingle _build() {
    _$WebhookSingle _$result;
    try {
      _$result = _$v ??
          _$WebhookSingle._(
            data: data.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'data';
        data.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'WebhookSingle', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
