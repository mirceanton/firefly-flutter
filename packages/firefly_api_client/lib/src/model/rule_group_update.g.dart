// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rule_group_update.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$RuleGroupUpdate extends RuleGroupUpdate {
  @override
  final String? title;
  @override
  final String? description;
  @override
  final int? order;
  @override
  final bool? active;

  factory _$RuleGroupUpdate([void Function(RuleGroupUpdateBuilder)? updates]) =>
      (RuleGroupUpdateBuilder()..update(updates))._build();

  _$RuleGroupUpdate._({this.title, this.description, this.order, this.active})
      : super._();
  @override
  RuleGroupUpdate rebuild(void Function(RuleGroupUpdateBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  RuleGroupUpdateBuilder toBuilder() => RuleGroupUpdateBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is RuleGroupUpdate &&
        title == other.title &&
        description == other.description &&
        order == other.order &&
        active == other.active;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, title.hashCode);
    _$hash = $jc(_$hash, description.hashCode);
    _$hash = $jc(_$hash, order.hashCode);
    _$hash = $jc(_$hash, active.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'RuleGroupUpdate')
          ..add('title', title)
          ..add('description', description)
          ..add('order', order)
          ..add('active', active))
        .toString();
  }
}

class RuleGroupUpdateBuilder
    implements Builder<RuleGroupUpdate, RuleGroupUpdateBuilder> {
  _$RuleGroupUpdate? _$v;

  String? _title;
  String? get title => _$this._title;
  set title(String? title) => _$this._title = title;

  String? _description;
  String? get description => _$this._description;
  set description(String? description) => _$this._description = description;

  int? _order;
  int? get order => _$this._order;
  set order(int? order) => _$this._order = order;

  bool? _active;
  bool? get active => _$this._active;
  set active(bool? active) => _$this._active = active;

  RuleGroupUpdateBuilder() {
    RuleGroupUpdate._defaults(this);
  }

  RuleGroupUpdateBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _title = $v.title;
      _description = $v.description;
      _order = $v.order;
      _active = $v.active;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(RuleGroupUpdate other) {
    _$v = other as _$RuleGroupUpdate;
  }

  @override
  void update(void Function(RuleGroupUpdateBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  RuleGroupUpdate build() => _build();

  _$RuleGroupUpdate _build() {
    final _$result = _$v ??
        _$RuleGroupUpdate._(
          title: title,
          description: description,
          order: order,
          active: active,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
