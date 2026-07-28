// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'piggy_bank_account_read.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$PiggyBankAccountRead extends PiggyBankAccountRead {
  @override
  final String? accountId;
  @override
  final String? name;
  @override
  final String? currentAmount;
  @override
  final String? pcCurrentAmount;

  factory _$PiggyBankAccountRead(
          [void Function(PiggyBankAccountReadBuilder)? updates]) =>
      (PiggyBankAccountReadBuilder()..update(updates))._build();

  _$PiggyBankAccountRead._(
      {this.accountId, this.name, this.currentAmount, this.pcCurrentAmount})
      : super._();
  @override
  PiggyBankAccountRead rebuild(
          void Function(PiggyBankAccountReadBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  PiggyBankAccountReadBuilder toBuilder() =>
      PiggyBankAccountReadBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is PiggyBankAccountRead &&
        accountId == other.accountId &&
        name == other.name &&
        currentAmount == other.currentAmount &&
        pcCurrentAmount == other.pcCurrentAmount;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, accountId.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, currentAmount.hashCode);
    _$hash = $jc(_$hash, pcCurrentAmount.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'PiggyBankAccountRead')
          ..add('accountId', accountId)
          ..add('name', name)
          ..add('currentAmount', currentAmount)
          ..add('pcCurrentAmount', pcCurrentAmount))
        .toString();
  }
}

class PiggyBankAccountReadBuilder
    implements Builder<PiggyBankAccountRead, PiggyBankAccountReadBuilder> {
  _$PiggyBankAccountRead? _$v;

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

  String? _pcCurrentAmount;
  String? get pcCurrentAmount => _$this._pcCurrentAmount;
  set pcCurrentAmount(String? pcCurrentAmount) =>
      _$this._pcCurrentAmount = pcCurrentAmount;

  PiggyBankAccountReadBuilder() {
    PiggyBankAccountRead._defaults(this);
  }

  PiggyBankAccountReadBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _accountId = $v.accountId;
      _name = $v.name;
      _currentAmount = $v.currentAmount;
      _pcCurrentAmount = $v.pcCurrentAmount;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(PiggyBankAccountRead other) {
    _$v = other as _$PiggyBankAccountRead;
  }

  @override
  void update(void Function(PiggyBankAccountReadBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  PiggyBankAccountRead build() => _build();

  _$PiggyBankAccountRead _build() {
    final _$result = _$v ??
        _$PiggyBankAccountRead._(
          accountId: accountId,
          name: name,
          currentAmount: currentAmount,
          pcCurrentAmount: pcCurrentAmount,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
