// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transaction_link_array.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$TransactionLinkArray extends TransactionLinkArray {
  @override
  final BuiltList<TransactionLinkRead> data;
  @override
  final Meta meta;
  @override
  final PageLink links;

  factory _$TransactionLinkArray(
          [void Function(TransactionLinkArrayBuilder)? updates]) =>
      (TransactionLinkArrayBuilder()..update(updates))._build();

  _$TransactionLinkArray._(
      {required this.data, required this.meta, required this.links})
      : super._();
  @override
  TransactionLinkArray rebuild(
          void Function(TransactionLinkArrayBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  TransactionLinkArrayBuilder toBuilder() =>
      TransactionLinkArrayBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is TransactionLinkArray &&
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
    return (newBuiltValueToStringHelper(r'TransactionLinkArray')
          ..add('data', data)
          ..add('meta', meta)
          ..add('links', links))
        .toString();
  }
}

class TransactionLinkArrayBuilder
    implements Builder<TransactionLinkArray, TransactionLinkArrayBuilder> {
  _$TransactionLinkArray? _$v;

  ListBuilder<TransactionLinkRead>? _data;
  ListBuilder<TransactionLinkRead> get data =>
      _$this._data ??= ListBuilder<TransactionLinkRead>();
  set data(ListBuilder<TransactionLinkRead>? data) => _$this._data = data;

  MetaBuilder? _meta;
  MetaBuilder get meta => _$this._meta ??= MetaBuilder();
  set meta(MetaBuilder? meta) => _$this._meta = meta;

  PageLinkBuilder? _links;
  PageLinkBuilder get links => _$this._links ??= PageLinkBuilder();
  set links(PageLinkBuilder? links) => _$this._links = links;

  TransactionLinkArrayBuilder() {
    TransactionLinkArray._defaults(this);
  }

  TransactionLinkArrayBuilder get _$this {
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
  void replace(TransactionLinkArray other) {
    _$v = other as _$TransactionLinkArray;
  }

  @override
  void update(void Function(TransactionLinkArrayBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  TransactionLinkArray build() => _build();

  _$TransactionLinkArray _build() {
    _$TransactionLinkArray _$result;
    try {
      _$result = _$v ??
          _$TransactionLinkArray._(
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
            r'TransactionLinkArray', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
