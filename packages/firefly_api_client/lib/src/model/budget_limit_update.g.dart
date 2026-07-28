// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'budget_limit_update.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$BudgetLimitUpdate extends BudgetLimitUpdate {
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
  final String? period;
  @override
  final String? amount;
  @override
  final String? pcAmount;
  @override
  final String? spent;
  @override
  final String? notes;
  @override
  final bool? fireWebhooks;

  factory _$BudgetLimitUpdate(
          [void Function(BudgetLimitUpdateBuilder)? updates]) =>
      (BudgetLimitUpdateBuilder()..update(updates))._build();

  _$BudgetLimitUpdate._(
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
      this.period,
      this.amount,
      this.pcAmount,
      this.spent,
      this.notes,
      this.fireWebhooks})
      : super._();
  @override
  BudgetLimitUpdate rebuild(void Function(BudgetLimitUpdateBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  BudgetLimitUpdateBuilder toBuilder() =>
      BudgetLimitUpdateBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is BudgetLimitUpdate &&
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
        period == other.period &&
        amount == other.amount &&
        pcAmount == other.pcAmount &&
        spent == other.spent &&
        notes == other.notes &&
        fireWebhooks == other.fireWebhooks;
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
    _$hash = $jc(_$hash, period.hashCode);
    _$hash = $jc(_$hash, amount.hashCode);
    _$hash = $jc(_$hash, pcAmount.hashCode);
    _$hash = $jc(_$hash, spent.hashCode);
    _$hash = $jc(_$hash, notes.hashCode);
    _$hash = $jc(_$hash, fireWebhooks.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'BudgetLimitUpdate')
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
          ..add('period', period)
          ..add('amount', amount)
          ..add('pcAmount', pcAmount)
          ..add('spent', spent)
          ..add('notes', notes)
          ..add('fireWebhooks', fireWebhooks))
        .toString();
  }
}

class BudgetLimitUpdateBuilder
    implements Builder<BudgetLimitUpdate, BudgetLimitUpdateBuilder> {
  _$BudgetLimitUpdate? _$v;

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

  String? _period;
  String? get period => _$this._period;
  set period(String? period) => _$this._period = period;

  String? _amount;
  String? get amount => _$this._amount;
  set amount(String? amount) => _$this._amount = amount;

  String? _pcAmount;
  String? get pcAmount => _$this._pcAmount;
  set pcAmount(String? pcAmount) => _$this._pcAmount = pcAmount;

  String? _spent;
  String? get spent => _$this._spent;
  set spent(String? spent) => _$this._spent = spent;

  String? _notes;
  String? get notes => _$this._notes;
  set notes(String? notes) => _$this._notes = notes;

  bool? _fireWebhooks;
  bool? get fireWebhooks => _$this._fireWebhooks;
  set fireWebhooks(bool? fireWebhooks) => _$this._fireWebhooks = fireWebhooks;

  BudgetLimitUpdateBuilder() {
    BudgetLimitUpdate._defaults(this);
  }

  BudgetLimitUpdateBuilder get _$this {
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
      _period = $v.period;
      _amount = $v.amount;
      _pcAmount = $v.pcAmount;
      _spent = $v.spent;
      _notes = $v.notes;
      _fireWebhooks = $v.fireWebhooks;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(BudgetLimitUpdate other) {
    _$v = other as _$BudgetLimitUpdate;
  }

  @override
  void update(void Function(BudgetLimitUpdateBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  BudgetLimitUpdate build() => _build();

  _$BudgetLimitUpdate _build() {
    final _$result = _$v ??
        _$BudgetLimitUpdate._(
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
          period: period,
          amount: amount,
          pcAmount: pcAmount,
          spent: spent,
          notes: notes,
          fireWebhooks: fireWebhooks,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
