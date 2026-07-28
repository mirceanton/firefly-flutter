// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'autocomplete_budget.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$AutocompleteBudget extends AutocompleteBudget {
  @override
  final String id;
  @override
  final String name;
  @override
  final bool? active;

  factory _$AutocompleteBudget(
          [void Function(AutocompleteBudgetBuilder)? updates]) =>
      (AutocompleteBudgetBuilder()..update(updates))._build();

  _$AutocompleteBudget._({required this.id, required this.name, this.active})
      : super._();
  @override
  AutocompleteBudget rebuild(
          void Function(AutocompleteBudgetBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  AutocompleteBudgetBuilder toBuilder() =>
      AutocompleteBudgetBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is AutocompleteBudget &&
        id == other.id &&
        name == other.name &&
        active == other.active;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, active.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'AutocompleteBudget')
          ..add('id', id)
          ..add('name', name)
          ..add('active', active))
        .toString();
  }
}

class AutocompleteBudgetBuilder
    implements Builder<AutocompleteBudget, AutocompleteBudgetBuilder> {
  _$AutocompleteBudget? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  bool? _active;
  bool? get active => _$this._active;
  set active(bool? active) => _$this._active = active;

  AutocompleteBudgetBuilder() {
    AutocompleteBudget._defaults(this);
  }

  AutocompleteBudgetBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _name = $v.name;
      _active = $v.active;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(AutocompleteBudget other) {
    _$v = other as _$AutocompleteBudget;
  }

  @override
  void update(void Function(AutocompleteBudgetBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  AutocompleteBudget build() => _build();

  _$AutocompleteBudget _build() {
    final _$result = _$v ??
        _$AutocompleteBudget._(
          id: BuiltValueNullFieldError.checkNotNull(
              id, r'AutocompleteBudget', 'id'),
          name: BuiltValueNullFieldError.checkNotNull(
              name, r'AutocompleteBudget', 'name'),
          active: active,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
