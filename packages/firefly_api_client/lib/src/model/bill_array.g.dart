// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bill_array.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$BillArray extends BillArray {
  @override
  final BuiltList<BillRead> data;
  @override
  final Meta meta;

  factory _$BillArray([void Function(BillArrayBuilder)? updates]) =>
      (BillArrayBuilder()..update(updates))._build();

  _$BillArray._({required this.data, required this.meta}) : super._();
  @override
  BillArray rebuild(void Function(BillArrayBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  BillArrayBuilder toBuilder() => BillArrayBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is BillArray && data == other.data && meta == other.meta;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, data.hashCode);
    _$hash = $jc(_$hash, meta.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'BillArray')
          ..add('data', data)
          ..add('meta', meta))
        .toString();
  }
}

class BillArrayBuilder implements Builder<BillArray, BillArrayBuilder> {
  _$BillArray? _$v;

  ListBuilder<BillRead>? _data;
  ListBuilder<BillRead> get data => _$this._data ??= ListBuilder<BillRead>();
  set data(ListBuilder<BillRead>? data) => _$this._data = data;

  MetaBuilder? _meta;
  MetaBuilder get meta => _$this._meta ??= MetaBuilder();
  set meta(MetaBuilder? meta) => _$this._meta = meta;

  BillArrayBuilder() {
    BillArray._defaults(this);
  }

  BillArrayBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _data = $v.data.toBuilder();
      _meta = $v.meta.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(BillArray other) {
    _$v = other as _$BillArray;
  }

  @override
  void update(void Function(BillArrayBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  BillArray build() => _build();

  _$BillArray _build() {
    _$BillArray _$result;
    try {
      _$result = _$v ??
          _$BillArray._(
            data: data.build(),
            meta: meta.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'data';
        data.build();
        _$failedField = 'meta';
        meta.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'BillArray', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
