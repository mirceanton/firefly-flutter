// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rule_group.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$RuleGroup extends RuleGroup {
  @override
  final DateTime? createdAt;
  @override
  final DateTime? updatedAt;
  @override
  final String title;
  @override
  final String? description;
  @override
  final int? order;
  @override
  final bool? active;

  factory _$RuleGroup([void Function(RuleGroupBuilder)? updates]) =>
      (RuleGroupBuilder()..update(updates))._build();

  _$RuleGroup._(
      {this.createdAt,
      this.updatedAt,
      required this.title,
      this.description,
      this.order,
      this.active})
      : super._();
  @override
  RuleGroup rebuild(void Function(RuleGroupBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  RuleGroupBuilder toBuilder() => RuleGroupBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is RuleGroup &&
        createdAt == other.createdAt &&
        updatedAt == other.updatedAt &&
        title == other.title &&
        description == other.description &&
        order == other.order &&
        active == other.active;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, createdAt.hashCode);
    _$hash = $jc(_$hash, updatedAt.hashCode);
    _$hash = $jc(_$hash, title.hashCode);
    _$hash = $jc(_$hash, description.hashCode);
    _$hash = $jc(_$hash, order.hashCode);
    _$hash = $jc(_$hash, active.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'RuleGroup')
          ..add('createdAt', createdAt)
          ..add('updatedAt', updatedAt)
          ..add('title', title)
          ..add('description', description)
          ..add('order', order)
          ..add('active', active))
        .toString();
  }
}

class RuleGroupBuilder implements Builder<RuleGroup, RuleGroupBuilder> {
  _$RuleGroup? _$v;

  DateTime? _createdAt;
  DateTime? get createdAt => _$this._createdAt;
  set createdAt(DateTime? createdAt) => _$this._createdAt = createdAt;

  DateTime? _updatedAt;
  DateTime? get updatedAt => _$this._updatedAt;
  set updatedAt(DateTime? updatedAt) => _$this._updatedAt = updatedAt;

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

  RuleGroupBuilder() {
    RuleGroup._defaults(this);
  }

  RuleGroupBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _createdAt = $v.createdAt;
      _updatedAt = $v.updatedAt;
      _title = $v.title;
      _description = $v.description;
      _order = $v.order;
      _active = $v.active;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(RuleGroup other) {
    _$v = other as _$RuleGroup;
  }

  @override
  void update(void Function(RuleGroupBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  RuleGroup build() => _build();

  _$RuleGroup _build() {
    final _$result = _$v ??
        _$RuleGroup._(
          createdAt: createdAt,
          updatedAt: updatedAt,
          title: BuiltValueNullFieldError.checkNotNull(
              title, r'RuleGroup', 'title'),
          description: description,
          order: order,
          active: active,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
