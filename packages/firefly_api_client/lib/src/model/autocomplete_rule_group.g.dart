// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'autocomplete_rule_group.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$AutocompleteRuleGroup extends AutocompleteRuleGroup {
  @override
  final String id;
  @override
  final String name;
  @override
  final String? description;
  @override
  final bool? active;

  factory _$AutocompleteRuleGroup(
          [void Function(AutocompleteRuleGroupBuilder)? updates]) =>
      (AutocompleteRuleGroupBuilder()..update(updates))._build();

  _$AutocompleteRuleGroup._(
      {required this.id, required this.name, this.description, this.active})
      : super._();
  @override
  AutocompleteRuleGroup rebuild(
          void Function(AutocompleteRuleGroupBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  AutocompleteRuleGroupBuilder toBuilder() =>
      AutocompleteRuleGroupBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is AutocompleteRuleGroup &&
        id == other.id &&
        name == other.name &&
        description == other.description &&
        active == other.active;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, description.hashCode);
    _$hash = $jc(_$hash, active.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'AutocompleteRuleGroup')
          ..add('id', id)
          ..add('name', name)
          ..add('description', description)
          ..add('active', active))
        .toString();
  }
}

class AutocompleteRuleGroupBuilder
    implements Builder<AutocompleteRuleGroup, AutocompleteRuleGroupBuilder> {
  _$AutocompleteRuleGroup? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  String? _description;
  String? get description => _$this._description;
  set description(String? description) => _$this._description = description;

  bool? _active;
  bool? get active => _$this._active;
  set active(bool? active) => _$this._active = active;

  AutocompleteRuleGroupBuilder() {
    AutocompleteRuleGroup._defaults(this);
  }

  AutocompleteRuleGroupBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _name = $v.name;
      _description = $v.description;
      _active = $v.active;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(AutocompleteRuleGroup other) {
    _$v = other as _$AutocompleteRuleGroup;
  }

  @override
  void update(void Function(AutocompleteRuleGroupBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  AutocompleteRuleGroup build() => _build();

  _$AutocompleteRuleGroup _build() {
    final _$result = _$v ??
        _$AutocompleteRuleGroup._(
          id: BuiltValueNullFieldError.checkNotNull(
              id, r'AutocompleteRuleGroup', 'id'),
          name: BuiltValueNullFieldError.checkNotNull(
              name, r'AutocompleteRuleGroup', 'name'),
          description: description,
          active: active,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
