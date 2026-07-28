// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'webhook_attempt_array.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$WebhookAttemptArray extends WebhookAttemptArray {
  @override
  final BuiltList<WebhookAttemptRead> data;
  @override
  final Meta meta;

  factory _$WebhookAttemptArray(
          [void Function(WebhookAttemptArrayBuilder)? updates]) =>
      (WebhookAttemptArrayBuilder()..update(updates))._build();

  _$WebhookAttemptArray._({required this.data, required this.meta}) : super._();
  @override
  WebhookAttemptArray rebuild(
          void Function(WebhookAttemptArrayBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  WebhookAttemptArrayBuilder toBuilder() =>
      WebhookAttemptArrayBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is WebhookAttemptArray &&
        data == other.data &&
        meta == other.meta;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, data.hashCode);
    _$hash = $jc(_$hash, meta.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'WebhookAttemptArray')
          ..add('data', data)
          ..add('meta', meta))
        .toString();
  }
}

class WebhookAttemptArrayBuilder
    implements Builder<WebhookAttemptArray, WebhookAttemptArrayBuilder> {
  _$WebhookAttemptArray? _$v;

  ListBuilder<WebhookAttemptRead>? _data;
  ListBuilder<WebhookAttemptRead> get data =>
      _$this._data ??= ListBuilder<WebhookAttemptRead>();
  set data(ListBuilder<WebhookAttemptRead>? data) => _$this._data = data;

  MetaBuilder? _meta;
  MetaBuilder get meta => _$this._meta ??= MetaBuilder();
  set meta(MetaBuilder? meta) => _$this._meta = meta;

  WebhookAttemptArrayBuilder() {
    WebhookAttemptArray._defaults(this);
  }

  WebhookAttemptArrayBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _data = $v.data.toBuilder();
      _meta = $v.meta.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(WebhookAttemptArray other) {
    _$v = other as _$WebhookAttemptArray;
  }

  @override
  void update(void Function(WebhookAttemptArrayBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  WebhookAttemptArray build() => _build();

  _$WebhookAttemptArray _build() {
    _$WebhookAttemptArray _$result;
    try {
      _$result = _$v ??
          _$WebhookAttemptArray._(
            data: data.build(),
            meta: meta.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'data';
        data.build();
        _$failedField = 'meta';
        meta.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'WebhookAttemptArray', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
