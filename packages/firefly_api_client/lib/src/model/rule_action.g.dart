// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rule_action.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$RuleAction extends RuleAction {
  @override
  final String? id;
  @override
  final DateTime? createdAt;
  @override
  final DateTime? updatedAt;
  @override
  final RuleActionKeyword type;
  @override
  final String? value;
  @override
  final int? order;
  @override
  final bool? active;
  @override
  final bool? stopProcessing;

  factory _$RuleAction([void Function(RuleActionBuilder)? updates]) =>
      (RuleActionBuilder()..update(updates))._build();

  _$RuleAction._(
      {this.id,
      this.createdAt,
      this.updatedAt,
      required this.type,
      this.value,
      this.order,
      this.active,
      this.stopProcessing})
      : super._();
  @override
  RuleAction rebuild(void Function(RuleActionBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  RuleActionBuilder toBuilder() => RuleActionBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is RuleAction &&
        id == other.id &&
        createdAt == other.createdAt &&
        updatedAt == other.updatedAt &&
        type == other.type &&
        value == other.value &&
        order == other.order &&
        active == other.active &&
        stopProcessing == other.stopProcessing;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, createdAt.hashCode);
    _$hash = $jc(_$hash, updatedAt.hashCode);
    _$hash = $jc(_$hash, type.hashCode);
    _$hash = $jc(_$hash, value.hashCode);
    _$hash = $jc(_$hash, order.hashCode);
    _$hash = $jc(_$hash, active.hashCode);
    _$hash = $jc(_$hash, stopProcessing.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'RuleAction')
          ..add('id', id)
          ..add('createdAt', createdAt)
          ..add('updatedAt', updatedAt)
          ..add('type', type)
          ..add('value', value)
          ..add('order', order)
          ..add('active', active)
          ..add('stopProcessing', stopProcessing))
        .toString();
  }
}

class RuleActionBuilder implements Builder<RuleAction, RuleActionBuilder> {
  _$RuleAction? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  DateTime? _createdAt;
  DateTime? get createdAt => _$this._createdAt;
  set createdAt(DateTime? createdAt) => _$this._createdAt = createdAt;

  DateTime? _updatedAt;
  DateTime? get updatedAt => _$this._updatedAt;
  set updatedAt(DateTime? updatedAt) => _$this._updatedAt = updatedAt;

  RuleActionKeyword? _type;
  RuleActionKeyword? get type => _$this._type;
  set type(RuleActionKeyword? type) => _$this._type = type;

  String? _value;
  String? get value => _$this._value;
  set value(String? value) => _$this._value = value;

  int? _order;
  int? get order => _$this._order;
  set order(int? order) => _$this._order = order;

  bool? _active;
  bool? get active => _$this._active;
  set active(bool? active) => _$this._active = active;

  bool? _stopProcessing;
  bool? get stopProcessing => _$this._stopProcessing;
  set stopProcessing(bool? stopProcessing) =>
      _$this._stopProcessing = stopProcessing;

  RuleActionBuilder() {
    RuleAction._defaults(this);
  }

  RuleActionBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _createdAt = $v.createdAt;
      _updatedAt = $v.updatedAt;
      _type = $v.type;
      _value = $v.value;
      _order = $v.order;
      _active = $v.active;
      _stopProcessing = $v.stopProcessing;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(RuleAction other) {
    _$v = other as _$RuleAction;
  }

  @override
  void update(void Function(RuleActionBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  RuleAction build() => _build();

  _$RuleAction _build() {
    final _$result = _$v ??
        _$RuleAction._(
          id: id,
          createdAt: createdAt,
          updatedAt: updatedAt,
          type: BuiltValueNullFieldError.checkNotNull(
              type, r'RuleAction', 'type'),
          value: value,
          order: order,
          active: active,
          stopProcessing: stopProcessing,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
