// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rule_group_store.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$RuleGroupStore extends RuleGroupStore {
  @override
  final String title;
  @override
  final String? description;
  @override
  final int? order;
  @override
  final bool? active;

  factory _$RuleGroupStore([void Function(RuleGroupStoreBuilder)? updates]) =>
      (RuleGroupStoreBuilder()..update(updates))._build();

  _$RuleGroupStore._(
      {required this.title, this.description, this.order, this.active})
      : super._();
  @override
  RuleGroupStore rebuild(void Function(RuleGroupStoreBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  RuleGroupStoreBuilder toBuilder() => RuleGroupStoreBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is RuleGroupStore &&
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
    return (newBuiltValueToStringHelper(r'RuleGroupStore')
          ..add('title', title)
          ..add('description', description)
          ..add('order', order)
          ..add('active', active))
        .toString();
  }
}

class RuleGroupStoreBuilder
    implements Builder<RuleGroupStore, RuleGroupStoreBuilder> {
  _$RuleGroupStore? _$v;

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

  RuleGroupStoreBuilder() {
    RuleGroupStore._defaults(this);
  }

  RuleGroupStoreBuilder get _$this {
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
  void replace(RuleGroupStore other) {
    _$v = other as _$RuleGroupStore;
  }

  @override
  void update(void Function(RuleGroupStoreBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  RuleGroupStore build() => _build();

  _$RuleGroupStore _build() {
    final _$result = _$v ??
        _$RuleGroupStore._(
          title: BuiltValueNullFieldError.checkNotNull(
              title, r'RuleGroupStore', 'title'),
          description: description,
          order: order,
          active: active,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
