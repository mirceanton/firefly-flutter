// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'budget_update.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$BudgetUpdate extends BudgetUpdate {
  @override
  final String name;
  @override
  final bool? active;
  @override
  final int? order;
  @override
  final String? notes;
  @override
  final bool? fireWebhooks;
  @override
  final AutoBudgetType? autoBudgetType;
  @override
  final String? autoBudgetCurrencyId;
  @override
  final String? autoBudgetCurrencyCode;
  @override
  final String? autoBudgetAmount;
  @override
  final AutoBudgetPeriod? autoBudgetPeriod;

  factory _$BudgetUpdate([void Function(BudgetUpdateBuilder)? updates]) =>
      (BudgetUpdateBuilder()..update(updates))._build();

  _$BudgetUpdate._(
      {required this.name,
      this.active,
      this.order,
      this.notes,
      this.fireWebhooks,
      this.autoBudgetType,
      this.autoBudgetCurrencyId,
      this.autoBudgetCurrencyCode,
      this.autoBudgetAmount,
      this.autoBudgetPeriod})
      : super._();
  @override
  BudgetUpdate rebuild(void Function(BudgetUpdateBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  BudgetUpdateBuilder toBuilder() => BudgetUpdateBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is BudgetUpdate &&
        name == other.name &&
        active == other.active &&
        order == other.order &&
        notes == other.notes &&
        fireWebhooks == other.fireWebhooks &&
        autoBudgetType == other.autoBudgetType &&
        autoBudgetCurrencyId == other.autoBudgetCurrencyId &&
        autoBudgetCurrencyCode == other.autoBudgetCurrencyCode &&
        autoBudgetAmount == other.autoBudgetAmount &&
        autoBudgetPeriod == other.autoBudgetPeriod;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, active.hashCode);
    _$hash = $jc(_$hash, order.hashCode);
    _$hash = $jc(_$hash, notes.hashCode);
    _$hash = $jc(_$hash, fireWebhooks.hashCode);
    _$hash = $jc(_$hash, autoBudgetType.hashCode);
    _$hash = $jc(_$hash, autoBudgetCurrencyId.hashCode);
    _$hash = $jc(_$hash, autoBudgetCurrencyCode.hashCode);
    _$hash = $jc(_$hash, autoBudgetAmount.hashCode);
    _$hash = $jc(_$hash, autoBudgetPeriod.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'BudgetUpdate')
          ..add('name', name)
          ..add('active', active)
          ..add('order', order)
          ..add('notes', notes)
          ..add('fireWebhooks', fireWebhooks)
          ..add('autoBudgetType', autoBudgetType)
          ..add('autoBudgetCurrencyId', autoBudgetCurrencyId)
          ..add('autoBudgetCurrencyCode', autoBudgetCurrencyCode)
          ..add('autoBudgetAmount', autoBudgetAmount)
          ..add('autoBudgetPeriod', autoBudgetPeriod))
        .toString();
  }
}

class BudgetUpdateBuilder
    implements Builder<BudgetUpdate, BudgetUpdateBuilder> {
  _$BudgetUpdate? _$v;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  bool? _active;
  bool? get active => _$this._active;
  set active(bool? active) => _$this._active = active;

  int? _order;
  int? get order => _$this._order;
  set order(int? order) => _$this._order = order;

  String? _notes;
  String? get notes => _$this._notes;
  set notes(String? notes) => _$this._notes = notes;

  bool? _fireWebhooks;
  bool? get fireWebhooks => _$this._fireWebhooks;
  set fireWebhooks(bool? fireWebhooks) => _$this._fireWebhooks = fireWebhooks;

  AutoBudgetType? _autoBudgetType;
  AutoBudgetType? get autoBudgetType => _$this._autoBudgetType;
  set autoBudgetType(AutoBudgetType? autoBudgetType) =>
      _$this._autoBudgetType = autoBudgetType;

  String? _autoBudgetCurrencyId;
  String? get autoBudgetCurrencyId => _$this._autoBudgetCurrencyId;
  set autoBudgetCurrencyId(String? autoBudgetCurrencyId) =>
      _$this._autoBudgetCurrencyId = autoBudgetCurrencyId;

  String? _autoBudgetCurrencyCode;
  String? get autoBudgetCurrencyCode => _$this._autoBudgetCurrencyCode;
  set autoBudgetCurrencyCode(String? autoBudgetCurrencyCode) =>
      _$this._autoBudgetCurrencyCode = autoBudgetCurrencyCode;

  String? _autoBudgetAmount;
  String? get autoBudgetAmount => _$this._autoBudgetAmount;
  set autoBudgetAmount(String? autoBudgetAmount) =>
      _$this._autoBudgetAmount = autoBudgetAmount;

  AutoBudgetPeriod? _autoBudgetPeriod;
  AutoBudgetPeriod? get autoBudgetPeriod => _$this._autoBudgetPeriod;
  set autoBudgetPeriod(AutoBudgetPeriod? autoBudgetPeriod) =>
      _$this._autoBudgetPeriod = autoBudgetPeriod;

  BudgetUpdateBuilder() {
    BudgetUpdate._defaults(this);
  }

  BudgetUpdateBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _name = $v.name;
      _active = $v.active;
      _order = $v.order;
      _notes = $v.notes;
      _fireWebhooks = $v.fireWebhooks;
      _autoBudgetType = $v.autoBudgetType;
      _autoBudgetCurrencyId = $v.autoBudgetCurrencyId;
      _autoBudgetCurrencyCode = $v.autoBudgetCurrencyCode;
      _autoBudgetAmount = $v.autoBudgetAmount;
      _autoBudgetPeriod = $v.autoBudgetPeriod;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(BudgetUpdate other) {
    _$v = other as _$BudgetUpdate;
  }

  @override
  void update(void Function(BudgetUpdateBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  BudgetUpdate build() => _build();

  _$BudgetUpdate _build() {
    final _$result = _$v ??
        _$BudgetUpdate._(
          name: BuiltValueNullFieldError.checkNotNull(
              name, r'BudgetUpdate', 'name'),
          active: active,
          order: order,
          notes: notes,
          fireWebhooks: fireWebhooks,
          autoBudgetType: autoBudgetType,
          autoBudgetCurrencyId: autoBudgetCurrencyId,
          autoBudgetCurrencyCode: autoBudgetCurrencyCode,
          autoBudgetAmount: autoBudgetAmount,
          autoBudgetPeriod: autoBudgetPeriod,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
