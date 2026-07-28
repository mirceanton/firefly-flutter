// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'autocomplete_recurrence.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$AutocompleteRecurrence extends AutocompleteRecurrence {
  @override
  final String id;
  @override
  final String name;
  @override
  final String? description;
  @override
  final bool? active;

  factory _$AutocompleteRecurrence(
          [void Function(AutocompleteRecurrenceBuilder)? updates]) =>
      (AutocompleteRecurrenceBuilder()..update(updates))._build();

  _$AutocompleteRecurrence._(
      {required this.id, required this.name, this.description, this.active})
      : super._();
  @override
  AutocompleteRecurrence rebuild(
          void Function(AutocompleteRecurrenceBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  AutocompleteRecurrenceBuilder toBuilder() =>
      AutocompleteRecurrenceBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is AutocompleteRecurrence &&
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
    return (newBuiltValueToStringHelper(r'AutocompleteRecurrence')
          ..add('id', id)
          ..add('name', name)
          ..add('description', description)
          ..add('active', active))
        .toString();
  }
}

class AutocompleteRecurrenceBuilder
    implements Builder<AutocompleteRecurrence, AutocompleteRecurrenceBuilder> {
  _$AutocompleteRecurrence? _$v;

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

  AutocompleteRecurrenceBuilder() {
    AutocompleteRecurrence._defaults(this);
  }

  AutocompleteRecurrenceBuilder get _$this {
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
  void replace(AutocompleteRecurrence other) {
    _$v = other as _$AutocompleteRecurrence;
  }

  @override
  void update(void Function(AutocompleteRecurrenceBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  AutocompleteRecurrence build() => _build();

  _$AutocompleteRecurrence _build() {
    final _$result = _$v ??
        _$AutocompleteRecurrence._(
          id: BuiltValueNullFieldError.checkNotNull(
              id, r'AutocompleteRecurrence', 'id'),
          name: BuiltValueNullFieldError.checkNotNull(
              name, r'AutocompleteRecurrence', 'name'),
          description: description,
          active: active,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
