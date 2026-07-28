// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'piggy_bank_account_store.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$PiggyBankAccountStore extends PiggyBankAccountStore {
  @override
  final String? id;
  @override
  final String? name;
  @override
  final String? currentAmount;

  factory _$PiggyBankAccountStore(
          [void Function(PiggyBankAccountStoreBuilder)? updates]) =>
      (PiggyBankAccountStoreBuilder()..update(updates))._build();

  _$PiggyBankAccountStore._({this.id, this.name, this.currentAmount})
      : super._();
  @override
  PiggyBankAccountStore rebuild(
          void Function(PiggyBankAccountStoreBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  PiggyBankAccountStoreBuilder toBuilder() =>
      PiggyBankAccountStoreBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is PiggyBankAccountStore &&
        id == other.id &&
        name == other.name &&
        currentAmount == other.currentAmount;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, currentAmount.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'PiggyBankAccountStore')
          ..add('id', id)
          ..add('name', name)
          ..add('currentAmount', currentAmount))
        .toString();
  }
}

class PiggyBankAccountStoreBuilder
    implements Builder<PiggyBankAccountStore, PiggyBankAccountStoreBuilder> {
  _$PiggyBankAccountStore? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  String? _currentAmount;
  String? get currentAmount => _$this._currentAmount;
  set currentAmount(String? currentAmount) =>
      _$this._currentAmount = currentAmount;

  PiggyBankAccountStoreBuilder() {
    PiggyBankAccountStore._defaults(this);
  }

  PiggyBankAccountStoreBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _name = $v.name;
      _currentAmount = $v.currentAmount;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(PiggyBankAccountStore other) {
    _$v = other as _$PiggyBankAccountStore;
  }

  @override
  void update(void Function(PiggyBankAccountStoreBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  PiggyBankAccountStore build() => _build();

  _$PiggyBankAccountStore _build() {
    final _$result = _$v ??
        _$PiggyBankAccountStore._(
          id: id,
          name: name,
          currentAmount: currentAmount,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
