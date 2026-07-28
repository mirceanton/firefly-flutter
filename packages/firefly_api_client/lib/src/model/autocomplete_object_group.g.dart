// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'autocomplete_object_group.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$AutocompleteObjectGroup extends AutocompleteObjectGroup {
  @override
  final String id;
  @override
  final String title;
  @override
  final String name;

  factory _$AutocompleteObjectGroup(
          [void Function(AutocompleteObjectGroupBuilder)? updates]) =>
      (AutocompleteObjectGroupBuilder()..update(updates))._build();

  _$AutocompleteObjectGroup._(
      {required this.id, required this.title, required this.name})
      : super._();
  @override
  AutocompleteObjectGroup rebuild(
          void Function(AutocompleteObjectGroupBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  AutocompleteObjectGroupBuilder toBuilder() =>
      AutocompleteObjectGroupBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is AutocompleteObjectGroup &&
        id == other.id &&
        title == other.title &&
        name == other.name;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, title.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'AutocompleteObjectGroup')
          ..add('id', id)
          ..add('title', title)
          ..add('name', name))
        .toString();
  }
}

class AutocompleteObjectGroupBuilder
    implements
        Builder<AutocompleteObjectGroup, AutocompleteObjectGroupBuilder> {
  _$AutocompleteObjectGroup? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _title;
  String? get title => _$this._title;
  set title(String? title) => _$this._title = title;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  AutocompleteObjectGroupBuilder() {
    AutocompleteObjectGroup._defaults(this);
  }

  AutocompleteObjectGroupBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _title = $v.title;
      _name = $v.name;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(AutocompleteObjectGroup other) {
    _$v = other as _$AutocompleteObjectGroup;
  }

  @override
  void update(void Function(AutocompleteObjectGroupBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  AutocompleteObjectGroup build() => _build();

  _$AutocompleteObjectGroup _build() {
    final _$result = _$v ??
        _$AutocompleteObjectGroup._(
          id: BuiltValueNullFieldError.checkNotNull(
              id, r'AutocompleteObjectGroup', 'id'),
          title: BuiltValueNullFieldError.checkNotNull(
              title, r'AutocompleteObjectGroup', 'title'),
          name: BuiltValueNullFieldError.checkNotNull(
              name, r'AutocompleteObjectGroup', 'name'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
