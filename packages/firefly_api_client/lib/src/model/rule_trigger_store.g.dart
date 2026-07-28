// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rule_trigger_store.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$RuleTriggerStore extends RuleTriggerStore {
  @override
  final RuleTriggerKeyword type;
  @override
  final String value;
  @override
  final int? order;
  @override
  final bool? active;
  @override
  final bool? prohibited;
  @override
  final bool? stopProcessing;

  factory _$RuleTriggerStore(
          [void Function(RuleTriggerStoreBuilder)? updates]) =>
      (RuleTriggerStoreBuilder()..update(updates))._build();

  _$RuleTriggerStore._(
      {required this.type,
      required this.value,
      this.order,
      this.active,
      this.prohibited,
      this.stopProcessing})
      : super._();
  @override
  RuleTriggerStore rebuild(void Function(RuleTriggerStoreBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  RuleTriggerStoreBuilder toBuilder() =>
      RuleTriggerStoreBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is RuleTriggerStore &&
        type == other.type &&
        value == other.value &&
        order == other.order &&
        active == other.active &&
        prohibited == other.prohibited &&
        stopProcessing == other.stopProcessing;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, type.hashCode);
    _$hash = $jc(_$hash, value.hashCode);
    _$hash = $jc(_$hash, order.hashCode);
    _$hash = $jc(_$hash, active.hashCode);
    _$hash = $jc(_$hash, prohibited.hashCode);
    _$hash = $jc(_$hash, stopProcessing.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'RuleTriggerStore')
          ..add('type', type)
          ..add('value', value)
          ..add('order', order)
          ..add('active', active)
          ..add('prohibited', prohibited)
          ..add('stopProcessing', stopProcessing))
        .toString();
  }
}

class RuleTriggerStoreBuilder
    implements Builder<RuleTriggerStore, RuleTriggerStoreBuilder> {
  _$RuleTriggerStore? _$v;

  RuleTriggerKeyword? _type;
  RuleTriggerKeyword? get type => _$this._type;
  set type(RuleTriggerKeyword? type) => _$this._type = type;

  String? _value;
  String? get value => _$this._value;
  set value(String? value) => _$this._value = value;

  int? _order;
  int? get order => _$this._order;
  set order(int? order) => _$this._order = order;

  bool? _active;
  bool? get active => _$this._active;
  set active(bool? active) => _$this._active = active;

  bool? _prohibited;
  bool? get prohibited => _$this._prohibited;
  set prohibited(bool? prohibited) => _$this._prohibited = prohibited;

  bool? _stopProcessing;
  bool? get stopProcessing => _$this._stopProcessing;
  set stopProcessing(bool? stopProcessing) =>
      _$this._stopProcessing = stopProcessing;

  RuleTriggerStoreBuilder() {
    RuleTriggerStore._defaults(this);
  }

  RuleTriggerStoreBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _type = $v.type;
      _value = $v.value;
      _order = $v.order;
      _active = $v.active;
      _prohibited = $v.prohibited;
      _stopProcessing = $v.stopProcessing;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(RuleTriggerStore other) {
    _$v = other as _$RuleTriggerStore;
  }

  @override
  void update(void Function(RuleTriggerStoreBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  RuleTriggerStore build() => _build();

  _$RuleTriggerStore _build() {
    final _$result = _$v ??
        _$RuleTriggerStore._(
          type: BuiltValueNullFieldError.checkNotNull(
              type, r'RuleTriggerStore', 'type'),
          value: BuiltValueNullFieldError.checkNotNull(
              value, r'RuleTriggerStore', 'value'),
          order: order,
          active: active,
          prohibited: prohibited,
          stopProcessing: stopProcessing,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
