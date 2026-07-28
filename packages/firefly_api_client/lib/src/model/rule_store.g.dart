// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rule_store.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$RuleStore extends RuleStore {
  @override
  final String title;
  @override
  final String? description;
  @override
  final String ruleGroupId;
  @override
  final String? ruleGroupTitle;
  @override
  final int? order;
  @override
  final RuleTriggerType trigger;
  @override
  final bool? active;
  @override
  final bool? strict;
  @override
  final bool? stopProcessing;
  @override
  final BuiltList<RuleTriggerStore> triggers;
  @override
  final BuiltList<RuleActionStore> actions;

  factory _$RuleStore([void Function(RuleStoreBuilder)? updates]) =>
      (RuleStoreBuilder()..update(updates))._build();

  _$RuleStore._(
      {required this.title,
      this.description,
      required this.ruleGroupId,
      this.ruleGroupTitle,
      this.order,
      required this.trigger,
      this.active,
      this.strict,
      this.stopProcessing,
      required this.triggers,
      required this.actions})
      : super._();
  @override
  RuleStore rebuild(void Function(RuleStoreBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  RuleStoreBuilder toBuilder() => RuleStoreBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is RuleStore &&
        title == other.title &&
        description == other.description &&
        ruleGroupId == other.ruleGroupId &&
        ruleGroupTitle == other.ruleGroupTitle &&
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
    _$hash = $jc(_$hash, ruleGroupTitle.hashCode);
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
    return (newBuiltValueToStringHelper(r'RuleStore')
          ..add('title', title)
          ..add('description', description)
          ..add('ruleGroupId', ruleGroupId)
          ..add('ruleGroupTitle', ruleGroupTitle)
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

class RuleStoreBuilder implements Builder<RuleStore, RuleStoreBuilder> {
  _$RuleStore? _$v;

  String? _title;
  String? get title => _$this._title;
  set title(String? title) => _$this._title = title;

  String? _description;
  String? get description => _$this._description;
  set description(String? description) => _$this._description = description;

  String? _ruleGroupId;
  String? get ruleGroupId => _$this._ruleGroupId;
  set ruleGroupId(String? ruleGroupId) => _$this._ruleGroupId = ruleGroupId;

  String? _ruleGroupTitle;
  String? get ruleGroupTitle => _$this._ruleGroupTitle;
  set ruleGroupTitle(String? ruleGroupTitle) =>
      _$this._ruleGroupTitle = ruleGroupTitle;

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

  ListBuilder<RuleTriggerStore>? _triggers;
  ListBuilder<RuleTriggerStore> get triggers =>
      _$this._triggers ??= ListBuilder<RuleTriggerStore>();
  set triggers(ListBuilder<RuleTriggerStore>? triggers) =>
      _$this._triggers = triggers;

  ListBuilder<RuleActionStore>? _actions;
  ListBuilder<RuleActionStore> get actions =>
      _$this._actions ??= ListBuilder<RuleActionStore>();
  set actions(ListBuilder<RuleActionStore>? actions) =>
      _$this._actions = actions;

  RuleStoreBuilder() {
    RuleStore._defaults(this);
  }

  RuleStoreBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _title = $v.title;
      _description = $v.description;
      _ruleGroupId = $v.ruleGroupId;
      _ruleGroupTitle = $v.ruleGroupTitle;
      _order = $v.order;
      _trigger = $v.trigger;
      _active = $v.active;
      _strict = $v.strict;
      _stopProcessing = $v.stopProcessing;
      _triggers = $v.triggers.toBuilder();
      _actions = $v.actions.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(RuleStore other) {
    _$v = other as _$RuleStore;
  }

  @override
  void update(void Function(RuleStoreBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  RuleStore build() => _build();

  _$RuleStore _build() {
    _$RuleStore _$result;
    try {
      _$result = _$v ??
          _$RuleStore._(
            title: BuiltValueNullFieldError.checkNotNull(
                title, r'RuleStore', 'title'),
            description: description,
            ruleGroupId: BuiltValueNullFieldError.checkNotNull(
                ruleGroupId, r'RuleStore', 'ruleGroupId'),
            ruleGroupTitle: ruleGroupTitle,
            order: order,
            trigger: BuiltValueNullFieldError.checkNotNull(
                trigger, r'RuleStore', 'trigger'),
            active: active,
            strict: strict,
            stopProcessing: stopProcessing,
            triggers: triggers.build(),
            actions: actions.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'triggers';
        triggers.build();
        _$failedField = 'actions';
        actions.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'RuleStore', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
