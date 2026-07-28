// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'autocomplete_category.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$AutocompleteCategory extends AutocompleteCategory {
  @override
  final String id;
  @override
  final String name;

  factory _$AutocompleteCategory(
          [void Function(AutocompleteCategoryBuilder)? updates]) =>
      (AutocompleteCategoryBuilder()..update(updates))._build();

  _$AutocompleteCategory._({required this.id, required this.name}) : super._();
  @override
  AutocompleteCategory rebuild(
          void Function(AutocompleteCategoryBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  AutocompleteCategoryBuilder toBuilder() =>
      AutocompleteCategoryBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is AutocompleteCategory &&
        id == other.id &&
        name == other.name;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'AutocompleteCategory')
          ..add('id', id)
          ..add('name', name))
        .toString();
  }
}

class AutocompleteCategoryBuilder
    implements Builder<AutocompleteCategory, AutocompleteCategoryBuilder> {
  _$AutocompleteCategory? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  AutocompleteCategoryBuilder() {
    AutocompleteCategory._defaults(this);
  }

  AutocompleteCategoryBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _name = $v.name;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(AutocompleteCategory other) {
    _$v = other as _$AutocompleteCategory;
  }

  @override
  void update(void Function(AutocompleteCategoryBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  AutocompleteCategory build() => _build();

  _$AutocompleteCategory _build() {
    final _$result = _$v ??
        _$AutocompleteCategory._(
          id: BuiltValueNullFieldError.checkNotNull(
              id, r'AutocompleteCategory', 'id'),
          name: BuiltValueNullFieldError.checkNotNull(
              name, r'AutocompleteCategory', 'name'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
