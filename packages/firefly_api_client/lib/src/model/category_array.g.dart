// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'category_array.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$CategoryArray extends CategoryArray {
  @override
  final BuiltList<CategoryRead> data;
  @override
  final Meta meta;

  factory _$CategoryArray([void Function(CategoryArrayBuilder)? updates]) =>
      (CategoryArrayBuilder()..update(updates))._build();

  _$CategoryArray._({required this.data, required this.meta}) : super._();
  @override
  CategoryArray rebuild(void Function(CategoryArrayBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  CategoryArrayBuilder toBuilder() => CategoryArrayBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is CategoryArray && data == other.data && meta == other.meta;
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
    return (newBuiltValueToStringHelper(r'CategoryArray')
          ..add('data', data)
          ..add('meta', meta))
        .toString();
  }
}

class CategoryArrayBuilder
    implements Builder<CategoryArray, CategoryArrayBuilder> {
  _$CategoryArray? _$v;

  ListBuilder<CategoryRead>? _data;
  ListBuilder<CategoryRead> get data =>
      _$this._data ??= ListBuilder<CategoryRead>();
  set data(ListBuilder<CategoryRead>? data) => _$this._data = data;

  MetaBuilder? _meta;
  MetaBuilder get meta => _$this._meta ??= MetaBuilder();
  set meta(MetaBuilder? meta) => _$this._meta = meta;

  CategoryArrayBuilder() {
    CategoryArray._defaults(this);
  }

  CategoryArrayBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _data = $v.data.toBuilder();
      _meta = $v.meta.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(CategoryArray other) {
    _$v = other as _$CategoryArray;
  }

  @override
  void update(void Function(CategoryArrayBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  CategoryArray build() => _build();

  _$CategoryArray _build() {
    _$CategoryArray _$result;
    try {
      _$result = _$v ??
          _$CategoryArray._(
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
            r'CategoryArray', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
