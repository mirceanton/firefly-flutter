// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'piggy_bank_update.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$PiggyBankUpdate extends PiggyBankUpdate {
  @override
  final String? name;
  @override
  final BuiltList<PiggyBankAccountUpdate>? accounts;
  @override
  final String? currencyId;
  @override
  final String? currencyCode;
  @override
  final String? targetAmount;
  @override
  final Date? startDate;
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

  factory _$PiggyBankUpdate([void Function(PiggyBankUpdateBuilder)? updates]) =>
      (PiggyBankUpdateBuilder()..update(updates))._build();

  _$PiggyBankUpdate._(
      {this.name,
      this.accounts,
      this.currencyId,
      this.currencyCode,
      this.targetAmount,
      this.startDate,
      this.targetDate,
      this.order,
      this.active,
      this.notes,
      this.objectGroupId,
      this.objectGroupTitle})
      : super._();
  @override
  PiggyBankUpdate rebuild(void Function(PiggyBankUpdateBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  PiggyBankUpdateBuilder toBuilder() => PiggyBankUpdateBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is PiggyBankUpdate &&
        name == other.name &&
        accounts == other.accounts &&
        currencyId == other.currencyId &&
        currencyCode == other.currencyCode &&
        targetAmount == other.targetAmount &&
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
    _$hash = $jc(_$hash, currencyId.hashCode);
    _$hash = $jc(_$hash, currencyCode.hashCode);
    _$hash = $jc(_$hash, targetAmount.hashCode);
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
    return (newBuiltValueToStringHelper(r'PiggyBankUpdate')
          ..add('name', name)
          ..add('accounts', accounts)
          ..add('currencyId', currencyId)
          ..add('currencyCode', currencyCode)
          ..add('targetAmount', targetAmount)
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

class PiggyBankUpdateBuilder
    implements Builder<PiggyBankUpdate, PiggyBankUpdateBuilder> {
  _$PiggyBankUpdate? _$v;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  ListBuilder<PiggyBankAccountUpdate>? _accounts;
  ListBuilder<PiggyBankAccountUpdate> get accounts =>
      _$this._accounts ??= ListBuilder<PiggyBankAccountUpdate>();
  set accounts(ListBuilder<PiggyBankAccountUpdate>? accounts) =>
      _$this._accounts = accounts;

  String? _currencyId;
  String? get currencyId => _$this._currencyId;
  set currencyId(String? currencyId) => _$this._currencyId = currencyId;

  String? _currencyCode;
  String? get currencyCode => _$this._currencyCode;
  set currencyCode(String? currencyCode) => _$this._currencyCode = currencyCode;

  String? _targetAmount;
  String? get targetAmount => _$this._targetAmount;
  set targetAmount(String? targetAmount) => _$this._targetAmount = targetAmount;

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

  PiggyBankUpdateBuilder() {
    PiggyBankUpdate._defaults(this);
  }

  PiggyBankUpdateBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _name = $v.name;
      _accounts = $v.accounts?.toBuilder();
      _currencyId = $v.currencyId;
      _currencyCode = $v.currencyCode;
      _targetAmount = $v.targetAmount;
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
  void replace(PiggyBankUpdate other) {
    _$v = other as _$PiggyBankUpdate;
  }

  @override
  void update(void Function(PiggyBankUpdateBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  PiggyBankUpdate build() => _build();

  _$PiggyBankUpdate _build() {
    _$PiggyBankUpdate _$result;
    try {
      _$result = _$v ??
          _$PiggyBankUpdate._(
            name: name,
            accounts: _accounts?.build(),
            currencyId: currencyId,
            currencyCode: currencyCode,
            targetAmount: targetAmount,
            startDate: startDate,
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
            r'PiggyBankUpdate', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
