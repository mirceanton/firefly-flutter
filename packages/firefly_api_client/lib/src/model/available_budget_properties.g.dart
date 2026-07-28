// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'available_budget_properties.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$AvailableBudgetProperties extends AvailableBudgetProperties {
  @override
  final DateTime? createdAt;
  @override
  final DateTime? updatedAt;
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
  final String? amount;
  @override
  final String? pcAmount;
  @override
  final DateTime? start;
  @override
  final DateTime? end;
  @override
  final BuiltList<ArrayEntryWithCurrencyAndSum>? spentInBudgets;
  @override
  final BuiltList<ArrayEntryWithCurrencyAndSum>? pcSpentInBudgets;
  @override
  final BuiltList<ArrayEntryWithCurrencyAndSum>? spentOutsideBudgets;
  @override
  final BuiltList<ArrayEntryWithCurrencyAndSum>? pcSpentOutsideBudgets;

  factory _$AvailableBudgetProperties(
          [void Function(AvailableBudgetPropertiesBuilder)? updates]) =>
      (AvailableBudgetPropertiesBuilder()..update(updates))._build();

  _$AvailableBudgetProperties._(
      {this.createdAt,
      this.updatedAt,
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
      this.amount,
      this.pcAmount,
      this.start,
      this.end,
      this.spentInBudgets,
      this.pcSpentInBudgets,
      this.spentOutsideBudgets,
      this.pcSpentOutsideBudgets})
      : super._();
  @override
  AvailableBudgetProperties rebuild(
          void Function(AvailableBudgetPropertiesBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  AvailableBudgetPropertiesBuilder toBuilder() =>
      AvailableBudgetPropertiesBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is AvailableBudgetProperties &&
        createdAt == other.createdAt &&
        updatedAt == other.updatedAt &&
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
        amount == other.amount &&
        pcAmount == other.pcAmount &&
        start == other.start &&
        end == other.end &&
        spentInBudgets == other.spentInBudgets &&
        pcSpentInBudgets == other.pcSpentInBudgets &&
        spentOutsideBudgets == other.spentOutsideBudgets &&
        pcSpentOutsideBudgets == other.pcSpentOutsideBudgets;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, createdAt.hashCode);
    _$hash = $jc(_$hash, updatedAt.hashCode);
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
    _$hash = $jc(_$hash, amount.hashCode);
    _$hash = $jc(_$hash, pcAmount.hashCode);
    _$hash = $jc(_$hash, start.hashCode);
    _$hash = $jc(_$hash, end.hashCode);
    _$hash = $jc(_$hash, spentInBudgets.hashCode);
    _$hash = $jc(_$hash, pcSpentInBudgets.hashCode);
    _$hash = $jc(_$hash, spentOutsideBudgets.hashCode);
    _$hash = $jc(_$hash, pcSpentOutsideBudgets.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'AvailableBudgetProperties')
          ..add('createdAt', createdAt)
          ..add('updatedAt', updatedAt)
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
          ..add('amount', amount)
          ..add('pcAmount', pcAmount)
          ..add('start', start)
          ..add('end', end)
          ..add('spentInBudgets', spentInBudgets)
          ..add('pcSpentInBudgets', pcSpentInBudgets)
          ..add('spentOutsideBudgets', spentOutsideBudgets)
          ..add('pcSpentOutsideBudgets', pcSpentOutsideBudgets))
        .toString();
  }
}

class AvailableBudgetPropertiesBuilder
    implements
        Builder<AvailableBudgetProperties, AvailableBudgetPropertiesBuilder> {
  _$AvailableBudgetProperties? _$v;

  DateTime? _createdAt;
  DateTime? get createdAt => _$this._createdAt;
  set createdAt(DateTime? createdAt) => _$this._createdAt = createdAt;

  DateTime? _updatedAt;
  DateTime? get updatedAt => _$this._updatedAt;
  set updatedAt(DateTime? updatedAt) => _$this._updatedAt = updatedAt;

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

  String? _amount;
  String? get amount => _$this._amount;
  set amount(String? amount) => _$this._amount = amount;

  String? _pcAmount;
  String? get pcAmount => _$this._pcAmount;
  set pcAmount(String? pcAmount) => _$this._pcAmount = pcAmount;

  DateTime? _start;
  DateTime? get start => _$this._start;
  set start(DateTime? start) => _$this._start = start;

  DateTime? _end;
  DateTime? get end => _$this._end;
  set end(DateTime? end) => _$this._end = end;

  ListBuilder<ArrayEntryWithCurrencyAndSum>? _spentInBudgets;
  ListBuilder<ArrayEntryWithCurrencyAndSum> get spentInBudgets =>
      _$this._spentInBudgets ??= ListBuilder<ArrayEntryWithCurrencyAndSum>();
  set spentInBudgets(
          ListBuilder<ArrayEntryWithCurrencyAndSum>? spentInBudgets) =>
      _$this._spentInBudgets = spentInBudgets;

  ListBuilder<ArrayEntryWithCurrencyAndSum>? _pcSpentInBudgets;
  ListBuilder<ArrayEntryWithCurrencyAndSum> get pcSpentInBudgets =>
      _$this._pcSpentInBudgets ??= ListBuilder<ArrayEntryWithCurrencyAndSum>();
  set pcSpentInBudgets(
          ListBuilder<ArrayEntryWithCurrencyAndSum>? pcSpentInBudgets) =>
      _$this._pcSpentInBudgets = pcSpentInBudgets;

  ListBuilder<ArrayEntryWithCurrencyAndSum>? _spentOutsideBudgets;
  ListBuilder<ArrayEntryWithCurrencyAndSum> get spentOutsideBudgets =>
      _$this._spentOutsideBudgets ??=
          ListBuilder<ArrayEntryWithCurrencyAndSum>();
  set spentOutsideBudgets(
          ListBuilder<ArrayEntryWithCurrencyAndSum>? spentOutsideBudgets) =>
      _$this._spentOutsideBudgets = spentOutsideBudgets;

  ListBuilder<ArrayEntryWithCurrencyAndSum>? _pcSpentOutsideBudgets;
  ListBuilder<ArrayEntryWithCurrencyAndSum> get pcSpentOutsideBudgets =>
      _$this._pcSpentOutsideBudgets ??=
          ListBuilder<ArrayEntryWithCurrencyAndSum>();
  set pcSpentOutsideBudgets(
          ListBuilder<ArrayEntryWithCurrencyAndSum>? pcSpentOutsideBudgets) =>
      _$this._pcSpentOutsideBudgets = pcSpentOutsideBudgets;

  AvailableBudgetPropertiesBuilder() {
    AvailableBudgetProperties._defaults(this);
  }

  AvailableBudgetPropertiesBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _createdAt = $v.createdAt;
      _updatedAt = $v.updatedAt;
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
      _amount = $v.amount;
      _pcAmount = $v.pcAmount;
      _start = $v.start;
      _end = $v.end;
      _spentInBudgets = $v.spentInBudgets?.toBuilder();
      _pcSpentInBudgets = $v.pcSpentInBudgets?.toBuilder();
      _spentOutsideBudgets = $v.spentOutsideBudgets?.toBuilder();
      _pcSpentOutsideBudgets = $v.pcSpentOutsideBudgets?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(AvailableBudgetProperties other) {
    _$v = other as _$AvailableBudgetProperties;
  }

  @override
  void update(void Function(AvailableBudgetPropertiesBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  AvailableBudgetProperties build() => _build();

  _$AvailableBudgetProperties _build() {
    _$AvailableBudgetProperties _$result;
    try {
      _$result = _$v ??
          _$AvailableBudgetProperties._(
            createdAt: createdAt,
            updatedAt: updatedAt,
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
            amount: amount,
            pcAmount: pcAmount,
            start: start,
            end: end,
            spentInBudgets: _spentInBudgets?.build(),
            pcSpentInBudgets: _pcSpentInBudgets?.build(),
            spentOutsideBudgets: _spentOutsideBudgets?.build(),
            pcSpentOutsideBudgets: _pcSpentOutsideBudgets?.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'spentInBudgets';
        _spentInBudgets?.build();
        _$failedField = 'pcSpentInBudgets';
        _pcSpentInBudgets?.build();
        _$failedField = 'spentOutsideBudgets';
        _spentOutsideBudgets?.build();
        _$failedField = 'pcSpentOutsideBudgets';
        _pcSpentOutsideBudgets?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'AvailableBudgetProperties', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
