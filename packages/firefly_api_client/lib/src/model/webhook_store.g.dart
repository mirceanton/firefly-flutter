// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'webhook_store.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$WebhookStore extends WebhookStore {
  @override
  final bool? active;
  @override
  final String title;
  @override
  final BuiltList<WebhookTrigger>? triggers;
  @override
  final BuiltList<WebhookResponse>? responses;
  @override
  final BuiltList<WebhookDelivery>? deliveries;
  @override
  final String url;

  factory _$WebhookStore([void Function(WebhookStoreBuilder)? updates]) =>
      (WebhookStoreBuilder()..update(updates))._build();

  _$WebhookStore._(
      {this.active,
      required this.title,
      this.triggers,
      this.responses,
      this.deliveries,
      required this.url})
      : super._();
  @override
  WebhookStore rebuild(void Function(WebhookStoreBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  WebhookStoreBuilder toBuilder() => WebhookStoreBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is WebhookStore &&
        active == other.active &&
        title == other.title &&
        triggers == other.triggers &&
        responses == other.responses &&
        deliveries == other.deliveries &&
        url == other.url;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, active.hashCode);
    _$hash = $jc(_$hash, title.hashCode);
    _$hash = $jc(_$hash, triggers.hashCode);
    _$hash = $jc(_$hash, responses.hashCode);
    _$hash = $jc(_$hash, deliveries.hashCode);
    _$hash = $jc(_$hash, url.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'WebhookStore')
          ..add('active', active)
          ..add('title', title)
          ..add('triggers', triggers)
          ..add('responses', responses)
          ..add('deliveries', deliveries)
          ..add('url', url))
        .toString();
  }
}

class WebhookStoreBuilder
    implements Builder<WebhookStore, WebhookStoreBuilder> {
  _$WebhookStore? _$v;

  bool? _active;
  bool? get active => _$this._active;
  set active(bool? active) => _$this._active = active;

  String? _title;
  String? get title => _$this._title;
  set title(String? title) => _$this._title = title;

  ListBuilder<WebhookTrigger>? _triggers;
  ListBuilder<WebhookTrigger> get triggers =>
      _$this._triggers ??= ListBuilder<WebhookTrigger>();
  set triggers(ListBuilder<WebhookTrigger>? triggers) =>
      _$this._triggers = triggers;

  ListBuilder<WebhookResponse>? _responses;
  ListBuilder<WebhookResponse> get responses =>
      _$this._responses ??= ListBuilder<WebhookResponse>();
  set responses(ListBuilder<WebhookResponse>? responses) =>
      _$this._responses = responses;

  ListBuilder<WebhookDelivery>? _deliveries;
  ListBuilder<WebhookDelivery> get deliveries =>
      _$this._deliveries ??= ListBuilder<WebhookDelivery>();
  set deliveries(ListBuilder<WebhookDelivery>? deliveries) =>
      _$this._deliveries = deliveries;

  String? _url;
  String? get url => _$this._url;
  set url(String? url) => _$this._url = url;

  WebhookStoreBuilder() {
    WebhookStore._defaults(this);
  }

  WebhookStoreBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _active = $v.active;
      _title = $v.title;
      _triggers = $v.triggers?.toBuilder();
      _responses = $v.responses?.toBuilder();
      _deliveries = $v.deliveries?.toBuilder();
      _url = $v.url;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(WebhookStore other) {
    _$v = other as _$WebhookStore;
  }

  @override
  void update(void Function(WebhookStoreBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  WebhookStore build() => _build();

  _$WebhookStore _build() {
    _$WebhookStore _$result;
    try {
      _$result = _$v ??
          _$WebhookStore._(
            active: active,
            title: BuiltValueNullFieldError.checkNotNull(
                title, r'WebhookStore', 'title'),
            triggers: _triggers?.build(),
            responses: _responses?.build(),
            deliveries: _deliveries?.build(),
            url: BuiltValueNullFieldError.checkNotNull(
                url, r'WebhookStore', 'url'),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'triggers';
        _triggers?.build();
        _$failedField = 'responses';
        _responses?.build();
        _$failedField = 'deliveries';
        _deliveries?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'WebhookStore', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
