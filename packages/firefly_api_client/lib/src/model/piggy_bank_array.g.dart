// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'piggy_bank_array.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$PiggyBankArray extends PiggyBankArray {
  @override
  final BuiltList<PiggyBankRead> data;
  @override
  final Meta meta;
  @override
  final PageLink links;

  factory _$PiggyBankArray([void Function(PiggyBankArrayBuilder)? updates]) =>
      (PiggyBankArrayBuilder()..update(updates))._build();

  _$PiggyBankArray._(
      {required this.data, required this.meta, required this.links})
      : super._();
  @override
  PiggyBankArray rebuild(void Function(PiggyBankArrayBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  PiggyBankArrayBuilder toBuilder() => PiggyBankArrayBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is PiggyBankArray &&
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
    return (newBuiltValueToStringHelper(r'PiggyBankArray')
          ..add('data', data)
          ..add('meta', meta)
          ..add('links', links))
        .toString();
  }
}

class PiggyBankArrayBuilder
    implements Builder<PiggyBankArray, PiggyBankArrayBuilder> {
  _$PiggyBankArray? _$v;

  ListBuilder<PiggyBankRead>? _data;
  ListBuilder<PiggyBankRead> get data =>
      _$this._data ??= ListBuilder<PiggyBankRead>();
  set data(ListBuilder<PiggyBankRead>? data) => _$this._data = data;

  MetaBuilder? _meta;
  MetaBuilder get meta => _$this._meta ??= MetaBuilder();
  set meta(MetaBuilder? meta) => _$this._meta = meta;

  PageLinkBuilder? _links;
  PageLinkBuilder get links => _$this._links ??= PageLinkBuilder();
  set links(PageLinkBuilder? links) => _$this._links = links;

  PiggyBankArrayBuilder() {
    PiggyBankArray._defaults(this);
  }

  PiggyBankArrayBuilder get _$this {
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
  void replace(PiggyBankArray other) {
    _$v = other as _$PiggyBankArray;
  }

  @override
  void update(void Function(PiggyBankArrayBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  PiggyBankArray build() => _build();

  _$PiggyBankArray _build() {
    _$PiggyBankArray _$result;
    try {
      _$result = _$v ??
          _$PiggyBankArray._(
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
            r'PiggyBankArray', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
