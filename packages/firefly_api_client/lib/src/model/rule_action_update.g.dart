// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rule_action_update.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$RuleActionUpdate extends RuleActionUpdate {
  @override
  final RuleActionKeyword? type;
  @override
  final String? value;
  @override
  final int? order;
  @override
  final bool? active;
  @override
  final bool? stopProcessing;

  factory _$RuleActionUpdate(
          [void Function(RuleActionUpdateBuilder)? updates]) =>
      (RuleActionUpdateBuilder()..update(updates))._build();

  _$RuleActionUpdate._(
      {this.type, this.value, this.order, this.active, this.stopProcessing})
      : super._();
  @override
  RuleActionUpdate rebuild(void Function(RuleActionUpdateBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  RuleActionUpdateBuilder toBuilder() =>
      RuleActionUpdateBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is RuleActionUpdate &&
        type == other.type &&
        value == other.value &&
        order == other.order &&
        active == other.active &&
        stopProcessing == other.stopProcessing;
  }

  @override
  int get hashCode {
    var _$hash = 0;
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
    return (newBuiltValueToStringHelper(r'RuleActionUpdate')
          ..add('type', type)
          ..add('value', value)
          ..add('order', order)
          ..add('active', active)
          ..add('stopProcessing', stopProcessing))
        .toString();
  }
}

class RuleActionUpdateBuilder
    implements Builder<RuleActionUpdate, RuleActionUpdateBuilder> {
  _$RuleActionUpdate? _$v;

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

  RuleActionUpdateBuilder() {
    RuleActionUpdate._defaults(this);
  }

  RuleActionUpdateBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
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
  void replace(RuleActionUpdate other) {
    _$v = other as _$RuleActionUpdate;
  }

  @override
  void update(void Function(RuleActionUpdateBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  RuleActionUpdate build() => _build();

  _$RuleActionUpdate _build() {
    final _$result = _$v ??
        _$RuleActionUpdate._(
          type: type,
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
