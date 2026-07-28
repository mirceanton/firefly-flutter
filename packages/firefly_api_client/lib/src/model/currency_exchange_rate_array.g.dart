// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'currency_exchange_rate_array.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$CurrencyExchangeRateArray extends CurrencyExchangeRateArray {
  @override
  final BuiltList<CurrencyExchangeRateRead> data;
  @override
  final Meta meta;
  @override
  final PageLink links;

  factory _$CurrencyExchangeRateArray(
          [void Function(CurrencyExchangeRateArrayBuilder)? updates]) =>
      (CurrencyExchangeRateArrayBuilder()..update(updates))._build();

  _$CurrencyExchangeRateArray._(
      {required this.data, required this.meta, required this.links})
      : super._();
  @override
  CurrencyExchangeRateArray rebuild(
          void Function(CurrencyExchangeRateArrayBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  CurrencyExchangeRateArrayBuilder toBuilder() =>
      CurrencyExchangeRateArrayBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is CurrencyExchangeRateArray &&
        data == other.data &&
        meta == other.meta &&
        links == other.links;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, data.hashCode);
    _$hash = $jc(_$hash, meta.hashCode);
    _$hash = $jc(_$hash, links.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'CurrencyExchangeRateArray')
          ..add('data', data)
          ..add('meta', meta)
          ..add('links', links))
        .toString();
  }
}

class CurrencyExchangeRateArrayBuilder
    implements
        Builder<CurrencyExchangeRateArray, CurrencyExchangeRateArrayBuilder> {
  _$CurrencyExchangeRateArray? _$v;

  ListBuilder<CurrencyExchangeRateRead>? _data;
  ListBuilder<CurrencyExchangeRateRead> get data =>
      _$this._data ??= ListBuilder<CurrencyExchangeRateRead>();
  set data(ListBuilder<CurrencyExchangeRateRead>? data) => _$this._data = data;

  MetaBuilder? _meta;
  MetaBuilder get meta => _$this._meta ??= MetaBuilder();
  set meta(MetaBuilder? meta) => _$this._meta = meta;

  PageLinkBuilder? _links;
  PageLinkBuilder get links => _$this._links ??= PageLinkBuilder();
  set links(PageLinkBuilder? links) => _$this._links = links;

  CurrencyExchangeRateArrayBuilder() {
    CurrencyExchangeRateArray._defaults(this);
  }

  CurrencyExchangeRateArrayBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _data = $v.data.toBuilder();
      _meta = $v.meta.toBuilder();
      _links = $v.links.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(CurrencyExchangeRateArray other) {
    _$v = other as _$CurrencyExchangeRateArray;
  }

  @override
  void update(void Function(CurrencyExchangeRateArrayBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  CurrencyExchangeRateArray build() => _build();

  _$CurrencyExchangeRateArray _build() {
    _$CurrencyExchangeRateArray _$result;
    try {
      _$result = _$v ??
          _$CurrencyExchangeRateArray._(
            data: data.build(),
            meta: meta.build(),
            links: links.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'data';
        data.build();
        _$failedField = 'meta';
        meta.build();
        _$failedField = 'links';
        links.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'CurrencyExchangeRateArray', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
