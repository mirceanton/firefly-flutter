// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'autocomplete_tag.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$AutocompleteTag extends AutocompleteTag {
  @override
  final String id;
  @override
  final String name;
  @override
  final String tag;

  factory _$AutocompleteTag([void Function(AutocompleteTagBuilder)? updates]) =>
      (AutocompleteTagBuilder()..update(updates))._build();

  _$AutocompleteTag._({required this.id, required this.name, required this.tag})
      : super._();
  @override
  AutocompleteTag rebuild(void Function(AutocompleteTagBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  AutocompleteTagBuilder toBuilder() => AutocompleteTagBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is AutocompleteTag &&
        id == other.id &&
        name == other.name &&
        tag == other.tag;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, tag.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'AutocompleteTag')
          ..add('id', id)
          ..add('name', name)
          ..add('tag', tag))
        .toString();
  }
}

class AutocompleteTagBuilder
    implements Builder<AutocompleteTag, AutocompleteTagBuilder> {
  _$AutocompleteTag? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  String? _tag;
  String? get tag => _$this._tag;
  set tag(String? tag) => _$this._tag = tag;

  AutocompleteTagBuilder() {
    AutocompleteTag._defaults(this);
  }

  AutocompleteTagBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _name = $v.name;
      _tag = $v.tag;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(AutocompleteTag other) {
    _$v = other as _$AutocompleteTag;
  }

  @override
  void update(void Function(AutocompleteTagBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  AutocompleteTag build() => _build();

  _$AutocompleteTag _build() {
    final _$result = _$v ??
        _$AutocompleteTag._(
          id: BuiltValueNullFieldError.checkNotNull(
              id, r'AutocompleteTag', 'id'),
          name: BuiltValueNullFieldError.checkNotNull(
              name, r'AutocompleteTag', 'name'),
          tag: BuiltValueNullFieldError.checkNotNull(
              tag, r'AutocompleteTag', 'tag'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
