// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'category_update.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$CategoryUpdate extends CategoryUpdate {
  @override
  final String name;
  @override
  final String? notes;

  factory _$CategoryUpdate([void Function(CategoryUpdateBuilder)? updates]) =>
      (CategoryUpdateBuilder()..update(updates))._build();

  _$CategoryUpdate._({required this.name, this.notes}) : super._();
  @override
  CategoryUpdate rebuild(void Function(CategoryUpdateBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  CategoryUpdateBuilder toBuilder() => CategoryUpdateBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is CategoryUpdate &&
        name == other.name &&
        notes == other.notes;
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
    return (newBuiltValueToStringHelper(r'CategoryUpdate')
          ..add('name', name)
          ..add('notes', notes))
        .toString();
  }
}

class CategoryUpdateBuilder
    implements Builder<CategoryUpdate, CategoryUpdateBuilder> {
  _$CategoryUpdate? _$v;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  String? _notes;
  String? get notes => _$this._notes;
  set notes(String? notes) => _$this._notes = notes;

  CategoryUpdateBuilder() {
    CategoryUpdate._defaults(this);
  }

  CategoryUpdateBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _name = $v.name;
      _notes = $v.notes;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(CategoryUpdate other) {
    _$v = other as _$CategoryUpdate;
  }

  @override
  void update(void Function(CategoryUpdateBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  CategoryUpdate build() => _build();

  _$CategoryUpdate _build() {
    final _$result = _$v ??
        _$CategoryUpdate._(
          name: BuiltValueNullFieldError.checkNotNull(
              name, r'CategoryUpdate', 'name'),
          notes: notes,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
