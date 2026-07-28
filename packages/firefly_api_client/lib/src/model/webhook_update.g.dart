// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'webhook_update.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$WebhookUpdate extends WebhookUpdate {
  @override
  final bool? active;
  @override
  final String? title;
  @override
  final String? secret;
  @override
  final BuiltList<WebhookTrigger>? triggers;
  @override
  final BuiltList<WebhookResponse>? responses;
  @override
  final BuiltList<WebhookDelivery>? deliveries;
  @override
  final String? url;

  factory _$WebhookUpdate([void Function(WebhookUpdateBuilder)? updates]) =>
      (WebhookUpdateBuilder()..update(updates))._build();

  _$WebhookUpdate._(
      {this.active,
      this.title,
      this.secret,
      this.triggers,
      this.responses,
      this.deliveries,
      this.url})
      : super._();
  @override
  WebhookUpdate rebuild(void Function(WebhookUpdateBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  WebhookUpdateBuilder toBuilder() => WebhookUpdateBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is WebhookUpdate &&
        active == other.active &&
        title == other.title &&
        secret == other.secret &&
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
    _$hash = $jc(_$hash, secret.hashCode);
    _$hash = $jc(_$hash, triggers.hashCode);
    _$hash = $jc(_$hash, responses.hashCode);
    _$hash = $jc(_$hash, deliveries.hashCode);
    _$hash = $jc(_$hash, url.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'WebhookUpdate')
          ..add('active', active)
          ..add('title', title)
          ..add('secret', secret)
          ..add('triggers', triggers)
          ..add('responses', responses)
          ..add('deliveries', deliveries)
          ..add('url', url))
        .toString();
  }
}

class WebhookUpdateBuilder
    implements Builder<WebhookUpdate, WebhookUpdateBuilder> {
  _$WebhookUpdate? _$v;

  bool? _active;
  bool? get active => _$this._active;
  set active(bool? active) => _$this._active = active;

  String? _title;
  String? get title => _$this._title;
  set title(String? title) => _$this._title = title;

  String? _secret;
  String? get secret => _$this._secret;
  set secret(String? secret) => _$this._secret = secret;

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

  WebhookUpdateBuilder() {
    WebhookUpdate._defaults(this);
  }

  WebhookUpdateBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _active = $v.active;
      _title = $v.title;
      _secret = $v.secret;
      _triggers = $v.triggers?.toBuilder();
      _responses = $v.responses?.toBuilder();
      _deliveries = $v.deliveries?.toBuilder();
      _url = $v.url;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(WebhookUpdate other) {
    _$v = other as _$WebhookUpdate;
  }

  @override
  void update(void Function(WebhookUpdateBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  WebhookUpdate build() => _build();

  _$WebhookUpdate _build() {
    _$WebhookUpdate _$result;
    try {
      _$result = _$v ??
          _$WebhookUpdate._(
            active: active,
            title: title,
            secret: secret,
            triggers: _triggers?.build(),
            responses: _responses?.build(),
            deliveries: _deliveries?.build(),
            url: url,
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
            r'WebhookUpdate', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
