// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'currency_exchange_rate_read.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$CurrencyExchangeRateRead extends CurrencyExchangeRateRead {
  @override
  final String? type;
  @override
  final String? id;
  @override
  final CurrencyExchangeProperties? attributes;
  @override
  final ObjectLink? links;

  factory _$CurrencyExchangeRateRead(
          [void Function(CurrencyExchangeRateReadBuilder)? updates]) =>
      (CurrencyExchangeRateReadBuilder()..update(updates))._build();

  _$CurrencyExchangeRateRead._(
      {this.type, this.id, this.attributes, this.links})
      : super._();
  @override
  CurrencyExchangeRateRead rebuild(
          void Function(CurrencyExchangeRateReadBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  CurrencyExchangeRateReadBuilder toBuilder() =>
      CurrencyExchangeRateReadBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is CurrencyExchangeRateRead &&
        type == other.type &&
        id == other.id &&
        attributes == other.attributes &&
        links == other.links;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, type.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, attributes.hashCode);
    _$hash = $jc(_$hash, links.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'CurrencyExchangeRateRead')
          ..add('type', type)
          ..add('id', id)
          ..add('attributes', attributes)
          ..add('links', links))
        .toString();
  }
}

class CurrencyExchangeRateReadBuilder
    implements
        Builder<CurrencyExchangeRateRead, CurrencyExchangeRateReadBuilder> {
  _$CurrencyExchangeRateRead? _$v;

  String? _type;
  String? get type => _$this._type;
  set type(String? type) => _$this._type = type;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  CurrencyExchangePropertiesBuilder? _attributes;
  CurrencyExchangePropertiesBuilder get attributes =>
      _$this._attributes ??= CurrencyExchangePropertiesBuilder();
  set attributes(CurrencyExchangePropertiesBuilder? attributes) =>
      _$this._attributes = attributes;

  ObjectLinkBuilder? _links;
  ObjectLinkBuilder get links => _$this._links ??= ObjectLinkBuilder();
  set links(ObjectLinkBuilder? links) => _$this._links = links;

  CurrencyExchangeRateReadBuilder() {
    CurrencyExchangeRateRead._defaults(this);
  }

  CurrencyExchangeRateReadBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _type = $v.type;
      _id = $v.id;
      _attributes = $v.attributes?.toBuilder();
      _links = $v.links?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(CurrencyExchangeRateRead other) {
    _$v = other as _$CurrencyExchangeRateRead;
  }

  @override
  void update(void Function(CurrencyExchangeRateReadBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  CurrencyExchangeRateRead build() => _build();

  _$CurrencyExchangeRateRead _build() {
    _$CurrencyExchangeRateRead _$result;
    try {
      _$result = _$v ??
          _$CurrencyExchangeRateRead._(
            type: type,
            id: id,
            attributes: _attributes?.build(),
            links: _links?.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'attributes';
        _attributes?.build();
        _$failedField = 'links';
        _links?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'CurrencyExchangeRateRead', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
