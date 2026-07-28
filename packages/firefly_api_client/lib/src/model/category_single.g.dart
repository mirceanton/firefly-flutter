// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'category_single.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$CategorySingle extends CategorySingle {
  @override
  final CategoryRead data;

  factory _$CategorySingle([void Function(CategorySingleBuilder)? updates]) =>
      (CategorySingleBuilder()..update(updates))._build();

  _$CategorySingle._({required this.data}) : super._();
  @override
  CategorySingle rebuild(void Function(CategorySingleBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  CategorySingleBuilder toBuilder() => CategorySingleBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is CategorySingle && data == other.data;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, data.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'CategorySingle')..add('data', data))
        .toString();
  }
}

class CategorySingleBuilder
    implements Builder<CategorySingle, CategorySingleBuilder> {
  _$CategorySingle? _$v;

  CategoryReadBuilder? _data;
  CategoryReadBuilder get data => _$this._data ??= CategoryReadBuilder();
  set data(CategoryReadBuilder? data) => _$this._data = data;

  CategorySingleBuilder() {
    CategorySingle._defaults(this);
  }

  CategorySingleBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _data = $v.data.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(CategorySingle other) {
    _$v = other as _$CategorySingle;
  }

  @override
  void update(void Function(CategorySingleBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  CategorySingle build() => _build();

  _$CategorySingle _build() {
    _$CategorySingle _$result;
    try {
      _$result = _$v ??
          _$CategorySingle._(
            data: data.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'data';
        data.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'CategorySingle', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
