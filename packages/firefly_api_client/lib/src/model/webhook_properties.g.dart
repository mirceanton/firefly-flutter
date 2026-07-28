// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'webhook_properties.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$WebhookProperties extends WebhookProperties {
  @override
  final DateTime? createdAt;
  @override
  final DateTime? updatedAt;
  @override
  final bool? active;
  @override
  final String title;
  @override
  final String? secret;
  @override
  final BuiltList<WebhookTrigger>? triggers;
  @override
  final BuiltList<WebhookResponse>? responses;
  @override
  final BuiltList<WebhookDelivery>? deliveries;
  @override
  final String url;

  factory _$WebhookProperties(
          [void Function(WebhookPropertiesBuilder)? updates]) =>
      (WebhookPropertiesBuilder()..update(updates))._build();

  _$WebhookProperties._(
      {this.createdAt,
      this.updatedAt,
      this.active,
      required this.title,
      this.secret,
      this.triggers,
      this.responses,
      this.deliveries,
      required this.url})
      : super._();
  @override
  WebhookProperties rebuild(void Function(WebhookPropertiesBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  WebhookPropertiesBuilder toBuilder() =>
      WebhookPropertiesBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is WebhookProperties &&
        createdAt == other.createdAt &&
        updatedAt == other.updatedAt &&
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
    _$hash = $jc(_$hash, createdAt.hashCode);
    _$hash = $jc(_$hash, updatedAt.hashCode);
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
    return (newBuiltValueToStringHelper(r'WebhookProperties')
          ..add('createdAt', createdAt)
          ..add('updatedAt', updatedAt)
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

class WebhookPropertiesBuilder
    implements Builder<WebhookProperties, WebhookPropertiesBuilder> {
  _$WebhookProperties? _$v;

  DateTime? _createdAt;
  DateTime? get createdAt => _$this._createdAt;
  set createdAt(DateTime? createdAt) => _$this._createdAt = createdAt;

  DateTime? _updatedAt;
  DateTime? get updatedAt => _$this._updatedAt;
  set updatedAt(DateTime? updatedAt) => _$this._updatedAt = updatedAt;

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

  WebhookPropertiesBuilder() {
    WebhookProperties._defaults(this);
  }

  WebhookPropertiesBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _createdAt = $v.createdAt;
      _updatedAt = $v.updatedAt;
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
  void replace(WebhookProperties other) {
    _$v = other as _$WebhookProperties;
  }

  @override
  void update(void Function(WebhookPropertiesBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  WebhookProperties build() => _build();

  _$WebhookProperties _build() {
    _$WebhookProperties _$result;
    try {
      _$result = _$v ??
          _$WebhookProperties._(
            createdAt: createdAt,
            updatedAt: updatedAt,
            active: active,
            title: BuiltValueNullFieldError.checkNotNull(
                title, r'WebhookProperties', 'title'),
            secret: secret,
            triggers: _triggers?.build(),
            responses: _responses?.build(),
            deliveries: _deliveries?.build(),
            url: BuiltValueNullFieldError.checkNotNull(
                url, r'WebhookProperties', 'url'),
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
            r'WebhookProperties', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
