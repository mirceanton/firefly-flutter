// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'piggy_bank_store.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$PiggyBankStore extends PiggyBankStore {
  @override
  final String name;
  @override
  final BuiltList<PiggyBankAccountStore>? accounts;
  @override
  final String? targetAmount;
  @override
  final String? currentAmount;
  @override
  final Date startDate;
  @override
  final Date? targetDate;
  @override
  final int? order;
  @override
  final bool? active;
  @override
  final String? notes;
  @override
  final String? objectGroupId;
  @override
  final String? objectGroupTitle;

  factory _$PiggyBankStore([void Function(PiggyBankStoreBuilder)? updates]) =>
      (PiggyBankStoreBuilder()..update(updates))._build();

  _$PiggyBankStore._(
      {required this.name,
      this.accounts,
      this.targetAmount,
      this.currentAmount,
      required this.startDate,
      this.targetDate,
      this.order,
      this.active,
      this.notes,
      this.objectGroupId,
      this.objectGroupTitle})
      : super._();
  @override
  PiggyBankStore rebuild(void Function(PiggyBankStoreBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  PiggyBankStoreBuilder toBuilder() => PiggyBankStoreBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is PiggyBankStore &&
        name == other.name &&
        accounts == other.accounts &&
        targetAmount == other.targetAmount &&
        currentAmount == other.currentAmount &&
        startDate == other.startDate &&
        targetDate == other.targetDate &&
        order == other.order &&
        active == other.active &&
        notes == other.notes &&
        objectGroupId == other.objectGroupId &&
        objectGroupTitle == other.objectGroupTitle;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, accounts.hashCode);
    _$hash = $jc(_$hash, targetAmount.hashCode);
    _$hash = $jc(_$hash, currentAmount.hashCode);
    _$hash = $jc(_$hash, startDate.hashCode);
    _$hash = $jc(_$hash, targetDate.hashCode);
    _$hash = $jc(_$hash, order.hashCode);
    _$hash = $jc(_$hash, active.hashCode);
    _$hash = $jc(_$hash, notes.hashCode);
    _$hash = $jc(_$hash, objectGroupId.hashCode);
    _$hash = $jc(_$hash, objectGroupTitle.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'PiggyBankStore')
          ..add('name', name)
          ..add('accounts', accounts)
          ..add('targetAmount', targetAmount)
          ..add('currentAmount', currentAmount)
          ..add('startDate', startDate)
          ..add('targetDate', targetDate)
          ..add('order', order)
          ..add('active', active)
          ..add('notes', notes)
          ..add('objectGroupId', objectGroupId)
          ..add('objectGroupTitle', objectGroupTitle))
        .toString();
  }
}

class PiggyBankStoreBuilder
    implements Builder<PiggyBankStore, PiggyBankStoreBuilder> {
  _$PiggyBankStore? _$v;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  ListBuilder<PiggyBankAccountStore>? _accounts;
  ListBuilder<PiggyBankAccountStore> get accounts =>
      _$this._accounts ??= ListBuilder<PiggyBankAccountStore>();
  set accounts(ListBuilder<PiggyBankAccountStore>? accounts) =>
      _$this._accounts = accounts;

  String? _targetAmount;
  String? get targetAmount => _$this._targetAmount;
  set targetAmount(String? targetAmount) => _$this._targetAmount = targetAmount;

  String? _currentAmount;
  String? get currentAmount => _$this._currentAmount;
  set currentAmount(String? currentAmount) =>
      _$this._currentAmount = currentAmount;

  Date? _startDate;
  Date? get startDate => _$this._startDate;
  set startDate(Date? startDate) => _$this._startDate = startDate;

  Date? _targetDate;
  Date? get targetDate => _$this._targetDate;
  set targetDate(Date? targetDate) => _$this._targetDate = targetDate;

  int? _order;
  int? get order => _$this._order;
  set order(int? order) => _$this._order = order;

  bool? _active;
  bool? get active => _$this._active;
  set active(bool? active) => _$this._active = active;

  String? _notes;
  String? get notes => _$this._notes;
  set notes(String? notes) => _$this._notes = notes;

  String? _objectGroupId;
  String? get objectGroupId => _$this._objectGroupId;
  set objectGroupId(String? objectGroupId) =>
      _$this._objectGroupId = objectGroupId;

  String? _objectGroupTitle;
  String? get objectGroupTitle => _$this._objectGroupTitle;
  set objectGroupTitle(String? objectGroupTitle) =>
      _$this._objectGroupTitle = objectGroupTitle;

  PiggyBankStoreBuilder() {
    PiggyBankStore._defaults(this);
  }

  PiggyBankStoreBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _name = $v.name;
      _accounts = $v.accounts?.toBuilder();
      _targetAmount = $v.targetAmount;
      _currentAmount = $v.currentAmount;
      _startDate = $v.startDate;
      _targetDate = $v.targetDate;
      _order = $v.order;
      _active = $v.active;
      _notes = $v.notes;
      _objectGroupId = $v.objectGroupId;
      _objectGroupTitle = $v.objectGroupTitle;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(PiggyBankStore other) {
    _$v = other as _$PiggyBankStore;
  }

  @override
  void update(void Function(PiggyBankStoreBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  PiggyBankStore build() => _build();

  _$PiggyBankStore _build() {
    _$PiggyBankStore _$result;
    try {
      _$result = _$v ??
          _$PiggyBankStore._(
            name: BuiltValueNullFieldError.checkNotNull(
                name, r'PiggyBankStore', 'name'),
            accounts: _accounts?.build(),
            targetAmount: targetAmount,
            currentAmount: currentAmount,
            startDate: BuiltValueNullFieldError.checkNotNull(
                startDate, r'PiggyBankStore', 'startDate'),
            targetDate: targetDate,
            order: order,
            active: active,
            notes: notes,
            objectGroupId: objectGroupId,
            objectGroupTitle: objectGroupTitle,
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'accounts';
        _accounts?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'PiggyBankStore', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
