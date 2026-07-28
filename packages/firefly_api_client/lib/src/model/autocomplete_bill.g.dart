// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'autocomplete_bill.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$AutocompleteBill extends AutocompleteBill {
  @override
  final String id;
  @override
  final String name;
  @override
  final bool? active;

  factory _$AutocompleteBill(
          [void Function(AutocompleteBillBuilder)? updates]) =>
      (AutocompleteBillBuilder()..update(updates))._build();

  _$AutocompleteBill._({required this.id, required this.name, this.active})
      : super._();
  @override
  AutocompleteBill rebuild(void Function(AutocompleteBillBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  AutocompleteBillBuilder toBuilder() =>
      AutocompleteBillBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is AutocompleteBill &&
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
    return (newBuiltValueToStringHelper(r'AutocompleteBill')
          ..add('id', id)
          ..add('name', name)
          ..add('active', active))
        .toString();
  }
}

class AutocompleteBillBuilder
    implements Builder<AutocompleteBill, AutocompleteBillBuilder> {
  _$AutocompleteBill? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  bool? _active;
  bool? get active => _$this._active;
  set active(bool? active) => _$this._active = active;

  AutocompleteBillBuilder() {
    AutocompleteBill._defaults(this);
  }

  AutocompleteBillBuilder get _$this {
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
  void replace(AutocompleteBill other) {
    _$v = other as _$AutocompleteBill;
  }

  @override
  void update(void Function(AutocompleteBillBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  AutocompleteBill build() => _build();

  _$AutocompleteBill _build() {
    final _$result = _$v ??
        _$AutocompleteBill._(
          id: BuiltValueNullFieldError.checkNotNull(
              id, r'AutocompleteBill', 'id'),
          name: BuiltValueNullFieldError.checkNotNull(
              name, r'AutocompleteBill', 'name'),
          active: active,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
