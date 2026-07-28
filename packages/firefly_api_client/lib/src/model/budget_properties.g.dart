// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'budget_properties.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$BudgetProperties extends BudgetProperties {
  @override
  final DateTime? createdAt;
  @override
  final DateTime? updatedAt;
  @override
  final bool? active;
  @override
  final String name;
  @override
  final int? order;
  @override
  final String? notes;
  @override
  final AutoBudgetType? autoBudgetType;
  @override
  final AutoBudgetPeriod? autoBudgetPeriod;
  @override
  final String? objectGroupId;
  @override
  final int? objectGroupOrder;
  @override
  final String? objectGroupTitle;
  @override
  final bool? objectHasCurrencySetting;
  @override
  final String? currencyId;
  @override
  final String? currencyName;
  @override
  final String? currencyCode;
  @override
  final String? currencySymbol;
  @override
  final int? currencyDecimalPlaces;
  @override
  final String? primaryCurrencyId;
  @override
  final String? primaryCurrencyName;
  @override
  final String? primaryCurrencyCode;
  @override
  final String? primaryCurrencySymbol;
  @override
  final int? primaryCurrencyDecimalPlaces;
  @override
  final String? autoBudgetAmount;
  @override
  final String? pcAutoBudgetAmount;
  @override
  final BuiltList<ArrayEntryWithCurrencyAndSum>? spent;
  @override
  final BuiltList<ArrayEntryWithCurrencyAndSum>? pcSpent;

  factory _$BudgetProperties(
          [void Function(BudgetPropertiesBuilder)? updates]) =>
      (BudgetPropertiesBuilder()..update(updates))._build();

  _$BudgetProperties._(
      {this.createdAt,
      this.updatedAt,
      this.active,
      required this.name,
      this.order,
      this.notes,
      this.autoBudgetType,
      this.autoBudgetPeriod,
      this.objectGroupId,
      this.objectGroupOrder,
      this.objectGroupTitle,
      this.objectHasCurrencySetting,
      this.currencyId,
      this.currencyName,
      this.currencyCode,
      this.currencySymbol,
      this.currencyDecimalPlaces,
      this.primaryCurrencyId,
      this.primaryCurrencyName,
      this.primaryCurrencyCode,
      this.primaryCurrencySymbol,
      this.primaryCurrencyDecimalPlaces,
      this.autoBudgetAmount,
      this.pcAutoBudgetAmount,
      this.spent,
      this.pcSpent})
      : super._();
  @override
  BudgetProperties rebuild(void Function(BudgetPropertiesBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  BudgetPropertiesBuilder toBuilder() =>
      BudgetPropertiesBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is BudgetProperties &&
        createdAt == other.createdAt &&
        updatedAt == other.updatedAt &&
        active == other.active &&
        name == other.name &&
        order == other.order &&
        notes == other.notes &&
        autoBudgetType == other.autoBudgetType &&
        autoBudgetPeriod == other.autoBudgetPeriod &&
        objectGroupId == other.objectGroupId &&
        objectGroupOrder == other.objectGroupOrder &&
        objectGroupTitle == other.objectGroupTitle &&
        objectHasCurrencySetting == other.objectHasCurrencySetting &&
        currencyId == other.currencyId &&
        currencyName == other.currencyName &&
        currencyCode == other.currencyCode &&
        currencySymbol == other.currencySymbol &&
        currencyDecimalPlaces == other.currencyDecimalPlaces &&
        primaryCurrencyId == other.primaryCurrencyId &&
        primaryCurrencyName == other.primaryCurrencyName &&
        primaryCurrencyCode == other.primaryCurrencyCode &&
        primaryCurrencySymbol == other.primaryCurrencySymbol &&
        primaryCurrencyDecimalPlaces == other.primaryCurrencyDecimalPlaces &&
        autoBudgetAmount == other.autoBudgetAmount &&
        pcAutoBudgetAmount == other.pcAutoBudgetAmount &&
        spent == other.spent &&
        pcSpent == other.pcSpent;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, createdAt.hashCode);
    _$hash = $jc(_$hash, updatedAt.hashCode);
    _$hash = $jc(_$hash, active.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, order.hashCode);
    _$hash = $jc(_$hash, notes.hashCode);
    _$hash = $jc(_$hash, autoBudgetType.hashCode);
    _$hash = $jc(_$hash, autoBudgetPeriod.hashCode);
    _$hash = $jc(_$hash, objectGroupId.hashCode);
    _$hash = $jc(_$hash, objectGroupOrder.hashCode);
    _$hash = $jc(_$hash, objectGroupTitle.hashCode);
    _$hash = $jc(_$hash, objectHasCurrencySetting.hashCode);
    _$hash = $jc(_$hash, currencyId.hashCode);
    _$hash = $jc(_$hash, currencyName.hashCode);
    _$hash = $jc(_$hash, currencyCode.hashCode);
    _$hash = $jc(_$hash, currencySymbol.hashCode);
    _$hash = $jc(_$hash, currencyDecimalPlaces.hashCode);
    _$hash = $jc(_$hash, primaryCurrencyId.hashCode);
    _$hash = $jc(_$hash, primaryCurrencyName.hashCode);
    _$hash = $jc(_$hash, primaryCurrencyCode.hashCode);
    _$hash = $jc(_$hash, primaryCurrencySymbol.hashCode);
    _$hash = $jc(_$hash, primaryCurrencyDecimalPlaces.hashCode);
    _$hash = $jc(_$hash, autoBudgetAmount.hashCode);
    _$hash = $jc(_$hash, pcAutoBudgetAmount.hashCode);
    _$hash = $jc(_$hash, spent.hashCode);
    _$hash = $jc(_$hash, pcSpent.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'BudgetProperties')
          ..add('createdAt', createdAt)
          ..add('updatedAt', updatedAt)
          ..add('active', active)
          ..add('name', name)
          ..add('order', order)
          ..add('notes', notes)
          ..add('autoBudgetType', autoBudgetType)
          ..add('autoBudgetPeriod', autoBudgetPeriod)
          ..add('objectGroupId', objectGroupId)
          ..add('objectGroupOrder', objectGroupOrder)
          ..add('objectGroupTitle', objectGroupTitle)
          ..add('objectHasCurrencySetting', objectHasCurrencySetting)
          ..add('currencyId', currencyId)
          ..add('currencyName', currencyName)
          ..add('currencyCode', currencyCode)
          ..add('currencySymbol', currencySymbol)
          ..add('currencyDecimalPlaces', currencyDecimalPlaces)
          ..add('primaryCurrencyId', primaryCurrencyId)
          ..add('primaryCurrencyName', primaryCurrencyName)
          ..add('primaryCurrencyCode', primaryCurrencyCode)
          ..add('primaryCurrencySymbol', primaryCurrencySymbol)
          ..add('primaryCurrencyDecimalPlaces', primaryCurrencyDecimalPlaces)
          ..add('autoBudgetAmount', autoBudgetAmount)
          ..add('pcAutoBudgetAmount', pcAutoBudgetAmount)
          ..add('spent', spent)
          ..add('pcSpent', pcSpent))
        .toString();
  }
}

class BudgetPropertiesBuilder
    implements Builder<BudgetProperties, BudgetPropertiesBuilder> {
  _$BudgetProperties? _$v;

  DateTime? _createdAt;
  DateTime? get createdAt => _$this._createdAt;
  set createdAt(DateTime? createdAt) => _$this._createdAt = createdAt;

  DateTime? _updatedAt;
  DateTime? get updatedAt => _$this._updatedAt;
  set updatedAt(DateTime? updatedAt) => _$this._updatedAt = updatedAt;

  bool? _active;
  bool? get active => _$this._active;
  set active(bool? active) => _$this._active = active;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  int? _order;
  int? get order => _$this._order;
  set order(int? order) => _$this._order = order;

  String? _notes;
  String? get notes => _$this._notes;
  set notes(String? notes) => _$this._notes = notes;

  AutoBudgetType? _autoBudgetType;
  AutoBudgetType? get autoBudgetType => _$this._autoBudgetType;
  set autoBudgetType(AutoBudgetType? autoBudgetType) =>
      _$this._autoBudgetType = autoBudgetType;

  AutoBudgetPeriod? _autoBudgetPeriod;
  AutoBudgetPeriod? get autoBudgetPeriod => _$this._autoBudgetPeriod;
  set autoBudgetPeriod(AutoBudgetPeriod? autoBudgetPeriod) =>
      _$this._autoBudgetPeriod = autoBudgetPeriod;

  String? _objectGroupId;
  String? get objectGroupId => _$this._objectGroupId;
  set objectGroupId(String? objectGroupId) =>
      _$this._objectGroupId = objectGroupId;

  int? _objectGroupOrder;
  int? get objectGroupOrder => _$this._objectGroupOrder;
  set objectGroupOrder(int? objectGroupOrder) =>
      _$this._objectGroupOrder = objectGroupOrder;

  String? _objectGroupTitle;
  String? get objectGroupTitle => _$this._objectGroupTitle;
  set objectGroupTitle(String? objectGroupTitle) =>
      _$this._objectGroupTitle = objectGroupTitle;

  bool? _objectHasCurrencySetting;
  bool? get objectHasCurrencySetting => _$this._objectHasCurrencySetting;
  set objectHasCurrencySetting(bool? objectHasCurrencySetting) =>
      _$this._objectHasCurrencySetting = objectHasCurrencySetting;

  String? _currencyId;
  String? get currencyId => _$this._currencyId;
  set currencyId(String? currencyId) => _$this._currencyId = currencyId;

  String? _currencyName;
  String? get currencyName => _$this._currencyName;
  set currencyName(String? currencyName) => _$this._currencyName = currencyName;

  String? _currencyCode;
  String? get currencyCode => _$this._currencyCode;
  set currencyCode(String? currencyCode) => _$this._currencyCode = currencyCode;

  String? _currencySymbol;
  String? get currencySymbol => _$this._currencySymbol;
  set currencySymbol(String? currencySymbol) =>
      _$this._currencySymbol = currencySymbol;

  int? _currencyDecimalPlaces;
  int? get currencyDecimalPlaces => _$this._currencyDecimalPlaces;
  set currencyDecimalPlaces(int? currencyDecimalPlaces) =>
      _$this._currencyDecimalPlaces = currencyDecimalPlaces;

  String? _primaryCurrencyId;
  String? get primaryCurrencyId => _$this._primaryCurrencyId;
  set primaryCurrencyId(String? primaryCurrencyId) =>
      _$this._primaryCurrencyId = primaryCurrencyId;

  String? _primaryCurrencyName;
  String? get primaryCurrencyName => _$this._primaryCurrencyName;
  set primaryCurrencyName(String? primaryCurrencyName) =>
      _$this._primaryCurrencyName = primaryCurrencyName;

  String? _primaryCurrencyCode;
  String? get primaryCurrencyCode => _$this._primaryCurrencyCode;
  set primaryCurrencyCode(String? primaryCurrencyCode) =>
      _$this._primaryCurrencyCode = primaryCurrencyCode;

  String? _primaryCurrencySymbol;
  String? get primaryCurrencySymbol => _$this._primaryCurrencySymbol;
  set primaryCurrencySymbol(String? primaryCurrencySymbol) =>
      _$this._primaryCurrencySymbol = primaryCurrencySymbol;

  int? _primaryCurrencyDecimalPlaces;
  int? get primaryCurrencyDecimalPlaces => _$this._primaryCurrencyDecimalPlaces;
  set primaryCurrencyDecimalPlaces(int? primaryCurrencyDecimalPlaces) =>
      _$this._primaryCurrencyDecimalPlaces = primaryCurrencyDecimalPlaces;

  String? _autoBudgetAmount;
  String? get autoBudgetAmount => _$this._autoBudgetAmount;
  set autoBudgetAmount(String? autoBudgetAmount) =>
      _$this._autoBudgetAmount = autoBudgetAmount;

  String? _pcAutoBudgetAmount;
  String? get pcAutoBudgetAmount => _$this._pcAutoBudgetAmount;
  set pcAutoBudgetAmount(String? pcAutoBudgetAmount) =>
      _$this._pcAutoBudgetAmount = pcAutoBudgetAmount;

  ListBuilder<ArrayEntryWithCurrencyAndSum>? _spent;
  ListBuilder<ArrayEntryWithCurrencyAndSum> get spent =>
      _$this._spent ??= ListBuilder<ArrayEntryWithCurrencyAndSum>();
  set spent(ListBuilder<ArrayEntryWithCurrencyAndSum>? spent) =>
      _$this._spent = spent;

  ListBuilder<ArrayEntryWithCurrencyAndSum>? _pcSpent;
  ListBuilder<ArrayEntryWithCurrencyAndSum> get pcSpent =>
      _$this._pcSpent ??= ListBuilder<ArrayEntryWithCurrencyAndSum>();
  set pcSpent(ListBuilder<ArrayEntryWithCurrencyAndSum>? pcSpent) =>
      _$this._pcSpent = pcSpent;

  BudgetPropertiesBuilder() {
    BudgetProperties._defaults(this);
  }

  BudgetPropertiesBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _createdAt = $v.createdAt;
      _updatedAt = $v.updatedAt;
      _active = $v.active;
      _name = $v.name;
      _order = $v.order;
      _notes = $v.notes;
      _autoBudgetType = $v.autoBudgetType;
      _autoBudgetPeriod = $v.autoBudgetPeriod;
      _objectGroupId = $v.objectGroupId;
      _objectGroupOrder = $v.objectGroupOrder;
      _objectGroupTitle = $v.objectGroupTitle;
      _objectHasCurrencySetting = $v.objectHasCurrencySetting;
      _currencyId = $v.currencyId;
      _currencyName = $v.currencyName;
      _currencyCode = $v.currencyCode;
      _currencySymbol = $v.currencySymbol;
      _currencyDecimalPlaces = $v.currencyDecimalPlaces;
      _primaryCurrencyId = $v.primaryCurrencyId;
      _primaryCurrencyName = $v.primaryCurrencyName;
      _primaryCurrencyCode = $v.primaryCurrencyCode;
      _primaryCurrencySymbol = $v.primaryCurrencySymbol;
      _primaryCurrencyDecimalPlaces = $v.primaryCurrencyDecimalPlaces;
      _autoBudgetAmount = $v.autoBudgetAmount;
      _pcAutoBudgetAmount = $v.pcAutoBudgetAmount;
      _spent = $v.spent?.toBuilder();
      _pcSpent = $v.pcSpent?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(BudgetProperties other) {
    _$v = other as _$BudgetProperties;
  }

  @override
  void update(void Function(BudgetPropertiesBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  BudgetProperties build() => _build();

  _$BudgetProperties _build() {
    _$BudgetProperties _$result;
    try {
      _$result = _$v ??
          _$BudgetProperties._(
            createdAt: createdAt,
            updatedAt: updatedAt,
            active: active,
            name: BuiltValueNullFieldError.checkNotNull(
                name, r'BudgetProperties', 'name'),
            order: order,
            notes: notes,
            autoBudgetType: autoBudgetType,
            autoBudgetPeriod: autoBudgetPeriod,
            objectGroupId: objectGroupId,
            objectGroupOrder: objectGroupOrder,
            objectGroupTitle: objectGroupTitle,
            objectHasCurrencySetting: objectHasCurrencySetting,
            currencyId: currencyId,
            currencyName: currencyName,
            currencyCode: currencyCode,
            currencySymbol: currencySymbol,
            currencyDecimalPlaces: currencyDecimalPlaces,
            primaryCurrencyId: primaryCurrencyId,
            primaryCurrencyName: primaryCurrencyName,
            primaryCurrencyCode: primaryCurrencyCode,
            primaryCurrencySymbol: primaryCurrencySymbol,
            primaryCurrencyDecimalPlaces: primaryCurrencyDecimalPlaces,
            autoBudgetAmount: autoBudgetAmount,
            pcAutoBudgetAmount: pcAutoBudgetAmount,
            spent: _spent?.build(),
            pcSpent: _pcSpent?.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'spent';
        _spent?.build();
        _$failedField = 'pcSpent';
        _pcSpent?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'BudgetProperties', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
