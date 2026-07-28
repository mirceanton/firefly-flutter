// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rule_update.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$RuleUpdate extends RuleUpdate {
  @override
  final String? title;
  @override
  final String? description;
  @override
  final String? ruleGroupId;
  @override
  final int? order;
  @override
  final RuleTriggerType? trigger;
  @override
  final bool? active;
  @override
  final bool? strict;
  @override
  final bool? stopProcessing;
  @override
  final BuiltList<RuleTriggerUpdate>? triggers;
  @override
  final BuiltList<RuleActionUpdate>? actions;

  factory _$RuleUpdate([void Function(RuleUpdateBuilder)? updates]) =>
      (RuleUpdateBuilder()..update(updates))._build();

  _$RuleUpdate._(
      {this.title,
      this.description,
      this.ruleGroupId,
      this.order,
      this.trigger,
      this.active,
      this.strict,
      this.stopProcessing,
      this.triggers,
      this.actions})
      : super._();
  @override
  RuleUpdate rebuild(void Function(RuleUpdateBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  RuleUpdateBuilder toBuilder() => RuleUpdateBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is RuleUpdate &&
        title == other.title &&
        description == other.description &&
        ruleGroupId == other.ruleGroupId &&
        order == other.order &&
        trigger == other.trigger &&
        active == other.active &&
        strict == other.strict &&
        stopProcessing == other.stopProcessing &&
        triggers == other.triggers &&
        actions == other.actions;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, title.hashCode);
    _$hash = $jc(_$hash, description.hashCode);
    _$hash = $jc(_$hash, ruleGroupId.hashCode);
    _$hash = $jc(_$hash, order.hashCode);
    _$hash = $jc(_$hash, trigger.hashCode);
    _$hash = $jc(_$hash, active.hashCode);
    _$hash = $jc(_$hash, strict.hashCode);
    _$hash = $jc(_$hash, stopProcessing.hashCode);
    _$hash = $jc(_$hash, triggers.hashCode);
    _$hash = $jc(_$hash, actions.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'RuleUpdate')
          ..add('title', title)
          ..add('description', description)
          ..add('ruleGroupId', ruleGroupId)
          ..add('order', order)
          ..add('trigger', trigger)
          ..add('active', active)
          ..add('strict', strict)
          ..add('stopProcessing', stopProcessing)
          ..add('triggers', triggers)
          ..add('actions', actions))
        .toString();
  }
}

class RuleUpdateBuilder implements Builder<RuleUpdate, RuleUpdateBuilder> {
  _$RuleUpdate? _$v;

  String? _title;
  String? get title => _$this._title;
  set title(String? title) => _$this._title = title;

  String? _description;
  String? get description => _$this._description;
  set description(String? description) => _$this._description = description;

  String? _ruleGroupId;
  String? get ruleGroupId => _$this._ruleGroupId;
  set ruleGroupId(String? ruleGroupId) => _$this._ruleGroupId = ruleGroupId;

  int? _order;
  int? get order => _$this._order;
  set order(int? order) => _$this._order = order;

  RuleTriggerType? _trigger;
  RuleTriggerType? get trigger => _$this._trigger;
  set trigger(RuleTriggerType? trigger) => _$this._trigger = trigger;

  bool? _active;
  bool? get active => _$this._active;
  set active(bool? active) => _$this._active = active;

  bool? _strict;
  bool? get strict => _$this._strict;
  set strict(bool? strict) => _$this._strict = strict;

  bool? _stopProcessing;
  bool? get stopProcessing => _$this._stopProcessing;
  set stopProcessing(bool? stopProcessing) =>
      _$this._stopProcessing = stopProcessing;

  ListBuilder<RuleTriggerUpdate>? _triggers;
  ListBuilder<RuleTriggerUpdate> get triggers =>
      _$this._triggers ??= ListBuilder<RuleTriggerUpdate>();
  set triggers(ListBuilder<RuleTriggerUpdate>? triggers) =>
      _$this._triggers = triggers;

  ListBuilder<RuleActionUpdate>? _actions;
  ListBuilder<RuleActionUpdate> get actions =>
      _$this._actions ??= ListBuilder<RuleActionUpdate>();
  set actions(ListBuilder<RuleActionUpdate>? actions) =>
      _$this._actions = actions;

  RuleUpdateBuilder() {
    RuleUpdate._defaults(this);
  }

  RuleUpdateBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _title = $v.title;
      _description = $v.description;
      _ruleGroupId = $v.ruleGroupId;
      _order = $v.order;
      _trigger = $v.trigger;
      _active = $v.active;
      _strict = $v.strict;
      _stopProcessing = $v.stopProcessing;
      _triggers = $v.triggers?.toBuilder();
      _actions = $v.actions?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(RuleUpdate other) {
    _$v = other as _$RuleUpdate;
  }

  @override
  void update(void Function(RuleUpdateBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  RuleUpdate build() => _build();

  _$RuleUpdate _build() {
    _$RuleUpdate _$result;
    try {
      _$result = _$v ??
          _$RuleUpdate._(
            title: title,
            description: description,
            ruleGroupId: ruleGroupId,
            order: order,
            trigger: trigger,
            active: active,
            strict: strict,
            stopProcessing: stopProcessing,
            triggers: _triggers?.build(),
            actions: _actions?.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'triggers';
        _triggers?.build();
        _$failedField = 'actions';
        _actions?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'RuleUpdate', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
