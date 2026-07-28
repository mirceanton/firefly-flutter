// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'budget_limit_properties.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$BudgetLimitProperties extends BudgetLimitProperties {
  @override
  final DateTime? createdAt;
  @override
  final DateTime? updatedAt;
  @override
  final DateTime? start;
  @override
  final DateTime? end;
  @override
  final String? budgetId;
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
  final String? period;
  @override
  final BuiltList<ArrayEntryWithCurrencyAndSum>? spent;
  @override
  final BuiltList<ArrayEntryWithCurrencyAndSum>? pcSpent;
  @override
  final String? notes;

  factory _$BudgetLimitProperties(
          [void Function(BudgetLimitPropertiesBuilder)? updates]) =>
      (BudgetLimitPropertiesBuilder()..update(updates))._build();

  _$BudgetLimitProperties._(
      {this.createdAt,
      this.updatedAt,
      this.start,
      this.end,
      this.budgetId,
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
      this.period,
      this.spent,
      this.pcSpent,
      this.notes})
      : super._();
  @override
  BudgetLimitProperties rebuild(
          void Function(BudgetLimitPropertiesBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  BudgetLimitPropertiesBuilder toBuilder() =>
      BudgetLimitPropertiesBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is BudgetLimitProperties &&
        createdAt == other.createdAt &&
        updatedAt == other.updatedAt &&
        start == other.start &&
        end == other.end &&
        budgetId == other.budgetId &&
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
        period == other.period &&
        spent == other.spent &&
        pcSpent == other.pcSpent &&
        notes == other.notes;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, createdAt.hashCode);
    _$hash = $jc(_$hash, updatedAt.hashCode);
    _$hash = $jc(_$hash, start.hashCode);
    _$hash = $jc(_$hash, end.hashCode);
    _$hash = $jc(_$hash, budgetId.hashCode);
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
    _$hash = $jc(_$hash, period.hashCode);
    _$hash = $jc(_$hash, spent.hashCode);
    _$hash = $jc(_$hash, pcSpent.hashCode);
    _$hash = $jc(_$hash, notes.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'BudgetLimitProperties')
          ..add('createdAt', createdAt)
          ..add('updatedAt', updatedAt)
          ..add('start', start)
          ..add('end', end)
          ..add('budgetId', budgetId)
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
          ..add('period', period)
          ..add('spent', spent)
          ..add('pcSpent', pcSpent)
          ..add('notes', notes))
        .toString();
  }
}

class BudgetLimitPropertiesBuilder
    implements Builder<BudgetLimitProperties, BudgetLimitPropertiesBuilder> {
  _$BudgetLimitProperties? _$v;

  DateTime? _createdAt;
  DateTime? get createdAt => _$this._createdAt;
  set createdAt(DateTime? createdAt) => _$this._createdAt = createdAt;

  DateTime? _updatedAt;
  DateTime? get updatedAt => _$this._updatedAt;
  set updatedAt(DateTime? updatedAt) => _$this._updatedAt = updatedAt;

  DateTime? _start;
  DateTime? get start => _$this._start;
  set start(DateTime? start) => _$this._start = start;

  DateTime? _end;
  DateTime? get end => _$this._end;
  set end(DateTime? end) => _$this._end = end;

  String? _budgetId;
  String? get budgetId => _$this._budgetId;
  set budgetId(String? budgetId) => _$this._budgetId = budgetId;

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

  String? _period;
  String? get period => _$this._period;
  set period(String? period) => _$this._period = period;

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

  String? _notes;
  String? get notes => _$this._notes;
  set notes(String? notes) => _$this._notes = notes;

  BudgetLimitPropertiesBuilder() {
    BudgetLimitProperties._defaults(this);
  }

  BudgetLimitPropertiesBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _createdAt = $v.createdAt;
      _updatedAt = $v.updatedAt;
      _start = $v.start;
      _end = $v.end;
      _budgetId = $v.budgetId;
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
      _period = $v.period;
      _spent = $v.spent?.toBuilder();
      _pcSpent = $v.pcSpent?.toBuilder();
      _notes = $v.notes;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(BudgetLimitProperties other) {
    _$v = other as _$BudgetLimitProperties;
  }

  @override
  void update(void Function(BudgetLimitPropertiesBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  BudgetLimitProperties build() => _build();

  _$BudgetLimitProperties _build() {
    _$BudgetLimitProperties _$result;
    try {
      _$result = _$v ??
          _$BudgetLimitProperties._(
            createdAt: createdAt,
            updatedAt: updatedAt,
            start: start,
            end: end,
            budgetId: budgetId,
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
            period: period,
            spent: _spent?.build(),
            pcSpent: _pcSpent?.build(),
            notes: notes,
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
            r'BudgetLimitProperties', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
