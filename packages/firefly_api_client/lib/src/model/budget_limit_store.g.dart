// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'budget_limit_store.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$BudgetLimitStore extends BudgetLimitStore {
  @override
  final String? currencyId;
  @override
  final String? currencyCode;
  @override
  final String budgetId;
  @override
  final Date start;
  @override
  final String? period;
  @override
  final Date end;
  @override
  final String amount;
  @override
  final String? notes;
  @override
  final bool? fireWebhooks;

  factory _$BudgetLimitStore(
          [void Function(BudgetLimitStoreBuilder)? updates]) =>
      (BudgetLimitStoreBuilder()..update(updates))._build();

  _$BudgetLimitStore._(
      {this.currencyId,
      this.currencyCode,
      required this.budgetId,
      required this.start,
      this.period,
      required this.end,
      required this.amount,
      this.notes,
      this.fireWebhooks})
      : super._();
  @override
  BudgetLimitStore rebuild(void Function(BudgetLimitStoreBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  BudgetLimitStoreBuilder toBuilder() =>
      BudgetLimitStoreBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is BudgetLimitStore &&
        currencyId == other.currencyId &&
        currencyCode == other.currencyCode &&
        budgetId == other.budgetId &&
        start == other.start &&
        period == other.period &&
        end == other.end &&
        amount == other.amount &&
        notes == other.notes &&
        fireWebhooks == other.fireWebhooks;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, currencyId.hashCode);
    _$hash = $jc(_$hash, currencyCode.hashCode);
    _$hash = $jc(_$hash, budgetId.hashCode);
    _$hash = $jc(_$hash, start.hashCode);
    _$hash = $jc(_$hash, period.hashCode);
    _$hash = $jc(_$hash, end.hashCode);
    _$hash = $jc(_$hash, amount.hashCode);
    _$hash = $jc(_$hash, notes.hashCode);
    _$hash = $jc(_$hash, fireWebhooks.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'BudgetLimitStore')
          ..add('currencyId', currencyId)
          ..add('currencyCode', currencyCode)
          ..add('budgetId', budgetId)
          ..add('start', start)
          ..add('period', period)
          ..add('end', end)
          ..add('amount', amount)
          ..add('notes', notes)
          ..add('fireWebhooks', fireWebhooks))
        .toString();
  }
}

class BudgetLimitStoreBuilder
    implements Builder<BudgetLimitStore, BudgetLimitStoreBuilder> {
  _$BudgetLimitStore? _$v;

  String? _currencyId;
  String? get currencyId => _$this._currencyId;
  set currencyId(String? currencyId) => _$this._currencyId = currencyId;

  String? _currencyCode;
  String? get currencyCode => _$this._currencyCode;
  set currencyCode(String? currencyCode) => _$this._currencyCode = currencyCode;

  String? _budgetId;
  String? get budgetId => _$this._budgetId;
  set budgetId(String? budgetId) => _$this._budgetId = budgetId;

  Date? _start;
  Date? get start => _$this._start;
  set start(Date? start) => _$this._start = start;

  String? _period;
  String? get period => _$this._period;
  set period(String? period) => _$this._period = period;

  Date? _end;
  Date? get end => _$this._end;
  set end(Date? end) => _$this._end = end;

  String? _amount;
  String? get amount => _$this._amount;
  set amount(String? amount) => _$this._amount = amount;

  String? _notes;
  String? get notes => _$this._notes;
  set notes(String? notes) => _$this._notes = notes;

  bool? _fireWebhooks;
  bool? get fireWebhooks => _$this._fireWebhooks;
  set fireWebhooks(bool? fireWebhooks) => _$this._fireWebhooks = fireWebhooks;

  BudgetLimitStoreBuilder() {
    BudgetLimitStore._defaults(this);
  }

  BudgetLimitStoreBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _currencyId = $v.currencyId;
      _currencyCode = $v.currencyCode;
      _budgetId = $v.budgetId;
      _start = $v.start;
      _period = $v.period;
      _end = $v.end;
      _amount = $v.amount;
      _notes = $v.notes;
      _fireWebhooks = $v.fireWebhooks;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(BudgetLimitStore other) {
    _$v = other as _$BudgetLimitStore;
  }

  @override
  void update(void Function(BudgetLimitStoreBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  BudgetLimitStore build() => _build();

  _$BudgetLimitStore _build() {
    final _$result = _$v ??
        _$BudgetLimitStore._(
          currencyId: currencyId,
          currencyCode: currencyCode,
          budgetId: BuiltValueNullFieldError.checkNotNull(
              budgetId, r'BudgetLimitStore', 'budgetId'),
          start: BuiltValueNullFieldError.checkNotNull(
              start, r'BudgetLimitStore', 'start'),
          period: period,
          end: BuiltValueNullFieldError.checkNotNull(
              end, r'BudgetLimitStore', 'end'),
          amount: BuiltValueNullFieldError.checkNotNull(
              amount, r'BudgetLimitStore', 'amount'),
          notes: notes,
          fireWebhooks: fireWebhooks,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
