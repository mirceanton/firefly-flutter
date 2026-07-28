// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'piggy_bank_event_array.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$PiggyBankEventArray extends PiggyBankEventArray {
  @override
  final BuiltList<PiggyBankEventRead> data;
  @override
  final Meta meta;
  @override
  final PageLink links;

  factory _$PiggyBankEventArray(
          [void Function(PiggyBankEventArrayBuilder)? updates]) =>
      (PiggyBankEventArrayBuilder()..update(updates))._build();

  _$PiggyBankEventArray._(
      {required this.data, required this.meta, required this.links})
      : super._();
  @override
  PiggyBankEventArray rebuild(
          void Function(PiggyBankEventArrayBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  PiggyBankEventArrayBuilder toBuilder() =>
      PiggyBankEventArrayBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is PiggyBankEventArray &&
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
    return (newBuiltValueToStringHelper(r'PiggyBankEventArray')
          ..add('data', data)
          ..add('meta', meta)
          ..add('links', links))
        .toString();
  }
}

class PiggyBankEventArrayBuilder
    implements Builder<PiggyBankEventArray, PiggyBankEventArrayBuilder> {
  _$PiggyBankEventArray? _$v;

  ListBuilder<PiggyBankEventRead>? _data;
  ListBuilder<PiggyBankEventRead> get data =>
      _$this._data ??= ListBuilder<PiggyBankEventRead>();
  set data(ListBuilder<PiggyBankEventRead>? data) => _$this._data = data;

  MetaBuilder? _meta;
  MetaBuilder get meta => _$this._meta ??= MetaBuilder();
  set meta(MetaBuilder? meta) => _$this._meta = meta;

  PageLinkBuilder? _links;
  PageLinkBuilder get links => _$this._links ??= PageLinkBuilder();
  set links(PageLinkBuilder? links) => _$this._links = links;

  PiggyBankEventArrayBuilder() {
    PiggyBankEventArray._defaults(this);
  }

  PiggyBankEventArrayBuilder get _$this {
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
  void replace(PiggyBankEventArray other) {
    _$v = other as _$PiggyBankEventArray;
  }

  @override
  void update(void Function(PiggyBankEventArrayBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  PiggyBankEventArray build() => _build();

  _$PiggyBankEventArray _build() {
    _$PiggyBankEventArray _$result;
    try {
      _$result = _$v ??
          _$PiggyBankEventArray._(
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
            r'PiggyBankEventArray', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
