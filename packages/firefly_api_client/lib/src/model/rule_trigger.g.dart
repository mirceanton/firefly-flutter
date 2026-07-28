// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rule_trigger.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$RuleTrigger extends RuleTrigger {
  @override
  final String? id;
  @override
  final DateTime? createdAt;
  @override
  final DateTime? updatedAt;
  @override
  final RuleTriggerKeyword type;
  @override
  final String value;
  @override
  final bool? prohibited;
  @override
  final int? order;
  @override
  final bool? active;
  @override
  final bool? stopProcessing;

  factory _$RuleTrigger([void Function(RuleTriggerBuilder)? updates]) =>
      (RuleTriggerBuilder()..update(updates))._build();

  _$RuleTrigger._(
      {this.id,
      this.createdAt,
      this.updatedAt,
      required this.type,
      required this.value,
      this.prohibited,
      this.order,
      this.active,
      this.stopProcessing})
      : super._();
  @override
  RuleTrigger rebuild(void Function(RuleTriggerBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  RuleTriggerBuilder toBuilder() => RuleTriggerBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is RuleTrigger &&
        id == other.id &&
        createdAt == other.createdAt &&
        updatedAt == other.updatedAt &&
        type == other.type &&
        value == other.value &&
        prohibited == other.prohibited &&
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
    _$hash = $jc(_$hash, prohibited.hashCode);
    _$hash = $jc(_$hash, order.hashCode);
    _$hash = $jc(_$hash, active.hashCode);
    _$hash = $jc(_$hash, stopProcessing.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'RuleTrigger')
          ..add('id', id)
          ..add('createdAt', createdAt)
          ..add('updatedAt', updatedAt)
          ..add('type', type)
          ..add('value', value)
          ..add('prohibited', prohibited)
          ..add('order', order)
          ..add('active', active)
          ..add('stopProcessing', stopProcessing))
        .toString();
  }
}

class RuleTriggerBuilder implements Builder<RuleTrigger, RuleTriggerBuilder> {
  _$RuleTrigger? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  DateTime? _createdAt;
  DateTime? get createdAt => _$this._createdAt;
  set createdAt(DateTime? createdAt) => _$this._createdAt = createdAt;

  DateTime? _updatedAt;
  DateTime? get updatedAt => _$this._updatedAt;
  set updatedAt(DateTime? updatedAt) => _$this._updatedAt = updatedAt;

  RuleTriggerKeyword? _type;
  RuleTriggerKeyword? get type => _$this._type;
  set type(RuleTriggerKeyword? type) => _$this._type = type;

  String? _value;
  String? get value => _$this._value;
  set value(String? value) => _$this._value = value;

  bool? _prohibited;
  bool? get prohibited => _$this._prohibited;
  set prohibited(bool? prohibited) => _$this._prohibited = prohibited;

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

  RuleTriggerBuilder() {
    RuleTrigger._defaults(this);
  }

  RuleTriggerBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _createdAt = $v.createdAt;
      _updatedAt = $v.updatedAt;
      _type = $v.type;
      _value = $v.value;
      _prohibited = $v.prohibited;
      _order = $v.order;
      _active = $v.active;
      _stopProcessing = $v.stopProcessing;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(RuleTrigger other) {
    _$v = other as _$RuleTrigger;
  }

  @override
  void update(void Function(RuleTriggerBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  RuleTrigger build() => _build();

  _$RuleTrigger _build() {
    final _$result = _$v ??
        _$RuleTrigger._(
          id: id,
          createdAt: createdAt,
          updatedAt: updatedAt,
          type: BuiltValueNullFieldError.checkNotNull(
              type, r'RuleTrigger', 'type'),
          value: BuiltValueNullFieldError.checkNotNull(
              value, r'RuleTrigger', 'value'),
          prohibited: prohibited,
          order: order,
          active: active,
          stopProcessing: stopProcessing,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
