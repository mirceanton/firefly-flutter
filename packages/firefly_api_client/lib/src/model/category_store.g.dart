// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'category_store.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$CategoryStore extends CategoryStore {
  @override
  final String name;
  @override
  final String? notes;

  factory _$CategoryStore([void Function(CategoryStoreBuilder)? updates]) =>
      (CategoryStoreBuilder()..update(updates))._build();

  _$CategoryStore._({required this.name, this.notes}) : super._();
  @override
  CategoryStore rebuild(void Function(CategoryStoreBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  CategoryStoreBuilder toBuilder() => CategoryStoreBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is CategoryStore && name == other.name && notes == other.notes;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, notes.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'CategoryStore')
          ..add('name', name)
          ..add('notes', notes))
        .toString();
  }
}

class CategoryStoreBuilder
    implements Builder<CategoryStore, CategoryStoreBuilder> {
  _$CategoryStore? _$v;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  String? _notes;
  String? get notes => _$this._notes;
  set notes(String? notes) => _$this._notes = notes;

  CategoryStoreBuilder() {
    CategoryStore._defaults(this);
  }

  CategoryStoreBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _name = $v.name;
      _notes = $v.notes;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(CategoryStore other) {
    _$v = other as _$CategoryStore;
  }

  @override
  void update(void Function(CategoryStoreBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  CategoryStore build() => _build();

  _$CategoryStore _build() {
    final _$result = _$v ??
        _$CategoryStore._(
          name: BuiltValueNullFieldError.checkNotNull(
              name, r'CategoryStore', 'name'),
          notes: notes,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
