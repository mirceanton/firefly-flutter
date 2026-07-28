// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'piggy_bank_account_update.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$PiggyBankAccountUpdate extends PiggyBankAccountUpdate {
  @override
  final String? accountId;
  @override
  final String? name;
  @override
  final String? currentAmount;

  factory _$PiggyBankAccountUpdate(
          [void Function(PiggyBankAccountUpdateBuilder)? updates]) =>
      (PiggyBankAccountUpdateBuilder()..update(updates))._build();

  _$PiggyBankAccountUpdate._({this.accountId, this.name, this.currentAmount})
      : super._();
  @override
  PiggyBankAccountUpdate rebuild(
          void Function(PiggyBankAccountUpdateBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  PiggyBankAccountUpdateBuilder toBuilder() =>
      PiggyBankAccountUpdateBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is PiggyBankAccountUpdate &&
        accountId == other.accountId &&
        name == other.name &&
        currentAmount == other.currentAmount;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, accountId.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, currentAmount.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'PiggyBankAccountUpdate')
          ..add('accountId', accountId)
          ..add('name', name)
          ..add('currentAmount', currentAmount))
        .toString();
  }
}

class PiggyBankAccountUpdateBuilder
    implements Builder<PiggyBankAccountUpdate, PiggyBankAccountUpdateBuilder> {
  _$PiggyBankAccountUpdate? _$v;

  String? _accountId;
  String? get accountId => _$this._accountId;
  set accountId(String? accountId) => _$this._accountId = accountId;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  String? _currentAmount;
  String? get currentAmount => _$this._currentAmount;
  set currentAmount(String? currentAmount) =>
      _$this._currentAmount = currentAmount;

  PiggyBankAccountUpdateBuilder() {
    PiggyBankAccountUpdate._defaults(this);
  }

  PiggyBankAccountUpdateBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _accountId = $v.accountId;
      _name = $v.name;
      _currentAmount = $v.currentAmount;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(PiggyBankAccountUpdate other) {
    _$v = other as _$PiggyBankAccountUpdate;
  }

  @override
  void update(void Function(PiggyBankAccountUpdateBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  PiggyBankAccountUpdate build() => _build();

  _$PiggyBankAccountUpdate _build() {
    final _$result = _$v ??
        _$PiggyBankAccountUpdate._(
          accountId: accountId,
          name: name,
          currentAmount: currentAmount,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
