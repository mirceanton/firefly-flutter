// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transaction_array.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$TransactionArray extends TransactionArray {
  @override
  final BuiltList<TransactionRead> data;
  @override
  final Meta meta;
  @override
  final PageLink links;

  factory _$TransactionArray(
          [void Function(TransactionArrayBuilder)? updates]) =>
      (TransactionArrayBuilder()..update(updates))._build();

  _$TransactionArray._(
      {required this.data, required this.meta, required this.links})
      : super._();
  @override
  TransactionArray rebuild(void Function(TransactionArrayBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  TransactionArrayBuilder toBuilder() =>
      TransactionArrayBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is TransactionArray &&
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
    return (newBuiltValueToStringHelper(r'TransactionArray')
          ..add('data', data)
          ..add('meta', meta)
          ..add('links', links))
        .toString();
  }
}

class TransactionArrayBuilder
    implements Builder<TransactionArray, TransactionArrayBuilder> {
  _$TransactionArray? _$v;

  ListBuilder<TransactionRead>? _data;
  ListBuilder<TransactionRead> get data =>
      _$this._data ??= ListBuilder<TransactionRead>();
  set data(ListBuilder<TransactionRead>? data) => _$this._data = data;

  MetaBuilder? _meta;
  MetaBuilder get meta => _$this._meta ??= MetaBuilder();
  set meta(MetaBuilder? meta) => _$this._meta = meta;

  PageLinkBuilder? _links;
  PageLinkBuilder get links => _$this._links ??= PageLinkBuilder();
  set links(PageLinkBuilder? links) => _$this._links = links;

  TransactionArrayBuilder() {
    TransactionArray._defaults(this);
  }

  TransactionArrayBuilder get _$this {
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
  void replace(TransactionArray other) {
    _$v = other as _$TransactionArray;
  }

  @override
  void update(void Function(TransactionArrayBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  TransactionArray build() => _build();

  _$TransactionArray _build() {
    _$TransactionArray _$result;
    try {
      _$result = _$v ??
          _$TransactionArray._(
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
            r'TransactionArray', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
