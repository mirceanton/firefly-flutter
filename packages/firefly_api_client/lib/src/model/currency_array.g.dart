// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'currency_array.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$CurrencyArray extends CurrencyArray {
  @override
  final BuiltList<CurrencyRead> data;
  @override
  final Meta meta;
  @override
  final PageLink links;

  factory _$CurrencyArray([void Function(CurrencyArrayBuilder)? updates]) =>
      (CurrencyArrayBuilder()..update(updates))._build();

  _$CurrencyArray._(
      {required this.data, required this.meta, required this.links})
      : super._();
  @override
  CurrencyArray rebuild(void Function(CurrencyArrayBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  CurrencyArrayBuilder toBuilder() => CurrencyArrayBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is CurrencyArray &&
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
    return (newBuiltValueToStringHelper(r'CurrencyArray')
          ..add('data', data)
          ..add('meta', meta)
          ..add('links', links))
        .toString();
  }
}

class CurrencyArrayBuilder
    implements Builder<CurrencyArray, CurrencyArrayBuilder> {
  _$CurrencyArray? _$v;

  ListBuilder<CurrencyRead>? _data;
  ListBuilder<CurrencyRead> get data =>
      _$this._data ??= ListBuilder<CurrencyRead>();
  set data(ListBuilder<CurrencyRead>? data) => _$this._data = data;

  MetaBuilder? _meta;
  MetaBuilder get meta => _$this._meta ??= MetaBuilder();
  set meta(MetaBuilder? meta) => _$this._meta = meta;

  PageLinkBuilder? _links;
  PageLinkBuilder get links => _$this._links ??= PageLinkBuilder();
  set links(PageLinkBuilder? links) => _$this._links = links;

  CurrencyArrayBuilder() {
    CurrencyArray._defaults(this);
  }

  CurrencyArrayBuilder get _$this {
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
  void replace(CurrencyArray other) {
    _$v = other as _$CurrencyArray;
  }

  @override
  void update(void Function(CurrencyArrayBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  CurrencyArray build() => _build();

  _$CurrencyArray _build() {
    _$CurrencyArray _$result;
    try {
      _$result = _$v ??
          _$CurrencyArray._(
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
            r'CurrencyArray', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
