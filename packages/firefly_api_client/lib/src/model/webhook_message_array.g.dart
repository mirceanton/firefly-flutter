// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'webhook_message_array.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$WebhookMessageArray extends WebhookMessageArray {
  @override
  final BuiltList<WebhookMessageRead> data;
  @override
  final Meta meta;

  factory _$WebhookMessageArray(
          [void Function(WebhookMessageArrayBuilder)? updates]) =>
      (WebhookMessageArrayBuilder()..update(updates))._build();

  _$WebhookMessageArray._({required this.data, required this.meta}) : super._();
  @override
  WebhookMessageArray rebuild(
          void Function(WebhookMessageArrayBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  WebhookMessageArrayBuilder toBuilder() =>
      WebhookMessageArrayBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is WebhookMessageArray &&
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
    return (newBuiltValueToStringHelper(r'WebhookMessageArray')
          ..add('data', data)
          ..add('meta', meta))
        .toString();
  }
}

class WebhookMessageArrayBuilder
    implements Builder<WebhookMessageArray, WebhookMessageArrayBuilder> {
  _$WebhookMessageArray? _$v;

  ListBuilder<WebhookMessageRead>? _data;
  ListBuilder<WebhookMessageRead> get data =>
      _$this._data ??= ListBuilder<WebhookMessageRead>();
  set data(ListBuilder<WebhookMessageRead>? data) => _$this._data = data;

  MetaBuilder? _meta;
  MetaBuilder get meta => _$this._meta ??= MetaBuilder();
  set meta(MetaBuilder? meta) => _$this._meta = meta;

  WebhookMessageArrayBuilder() {
    WebhookMessageArray._defaults(this);
  }

  WebhookMessageArrayBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _data = $v.data.toBuilder();
      _meta = $v.meta.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(WebhookMessageArray other) {
    _$v = other as _$WebhookMessageArray;
  }

  @override
  void update(void Function(WebhookMessageArrayBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  WebhookMessageArray build() => _build();

  _$WebhookMessageArray _build() {
    _$WebhookMessageArray _$result;
    try {
      _$result = _$v ??
          _$WebhookMessageArray._(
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
            r'WebhookMessageArray', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
