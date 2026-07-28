// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rule_action_store.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$RuleActionStore extends RuleActionStore {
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

  factory _$RuleActionStore([void Function(RuleActionStoreBuilder)? updates]) =>
      (RuleActionStoreBuilder()..update(updates))._build();

  _$RuleActionStore._(
      {required this.type,
      this.value,
      this.order,
      this.active,
      this.stopProcessing})
      : super._();
  @override
  RuleActionStore rebuild(void Function(RuleActionStoreBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  RuleActionStoreBuilder toBuilder() => RuleActionStoreBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is RuleActionStore &&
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
    return (newBuiltValueToStringHelper(r'RuleActionStore')
          ..add('type', type)
          ..add('value', value)
          ..add('order', order)
          ..add('active', active)
          ..add('stopProcessing', stopProcessing))
        .toString();
  }
}

class RuleActionStoreBuilder
    implements Builder<RuleActionStore, RuleActionStoreBuilder> {
  _$RuleActionStore? _$v;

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

  RuleActionStoreBuilder() {
    RuleActionStore._defaults(this);
  }

  RuleActionStoreBuilder get _$this {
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
  void replace(RuleActionStore other) {
    _$v = other as _$RuleActionStore;
  }

  @override
  void update(void Function(RuleActionStoreBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  RuleActionStore build() => _build();

  _$RuleActionStore _build() {
    final _$result = _$v ??
        _$RuleActionStore._(
          type: BuiltValueNullFieldError.checkNotNull(
              type, r'RuleActionStore', 'type'),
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
