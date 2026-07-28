// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'autocomplete_account.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$AutocompleteAccount extends AutocompleteAccount {
  @override
  final String id;
  @override
  final String name;
  @override
  final String nameWithBalance;
  @override
  final bool? active;
  @override
  final String type;
  @override
  final String currencyId;
  @override
  final String currencyName;
  @override
  final String currencyCode;
  @override
  final String currencySymbol;
  @override
  final int currencyDecimalPlaces;
  @override
  final String? accountCurrencyId;
  @override
  final String? accountCurrencyName;
  @override
  final String? accountCurrencyCode;
  @override
  final String? accountCurrencySymbol;
  @override
  final int? accountCurrencyDecimalPlaces;

  factory _$AutocompleteAccount(
          [void Function(AutocompleteAccountBuilder)? updates]) =>
      (AutocompleteAccountBuilder()..update(updates))._build();

  _$AutocompleteAccount._(
      {required this.id,
      required this.name,
      required this.nameWithBalance,
      this.active,
      required this.type,
      required this.currencyId,
      required this.currencyName,
      required this.currencyCode,
      required this.currencySymbol,
      required this.currencyDecimalPlaces,
      this.accountCurrencyId,
      this.accountCurrencyName,
      this.accountCurrencyCode,
      this.accountCurrencySymbol,
      this.accountCurrencyDecimalPlaces})
      : super._();
  @override
  AutocompleteAccount rebuild(
          void Function(AutocompleteAccountBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  AutocompleteAccountBuilder toBuilder() =>
      AutocompleteAccountBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is AutocompleteAccount &&
        id == other.id &&
        name == other.name &&
        nameWithBalance == other.nameWithBalance &&
        active == other.active &&
        type == other.type &&
        currencyId == other.currencyId &&
        currencyName == other.currencyName &&
        currencyCode == other.currencyCode &&
        currencySymbol == other.currencySymbol &&
        currencyDecimalPlaces == other.currencyDecimalPlaces &&
        accountCurrencyId == other.accountCurrencyId &&
        accountCurrencyName == other.accountCurrencyName &&
        accountCurrencyCode == other.accountCurrencyCode &&
        accountCurrencySymbol == other.accountCurrencySymbol &&
        accountCurrencyDecimalPlaces == other.accountCurrencyDecimalPlaces;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, nameWithBalance.hashCode);
    _$hash = $jc(_$hash, active.hashCode);
    _$hash = $jc(_$hash, type.hashCode);
    _$hash = $jc(_$hash, currencyId.hashCode);
    _$hash = $jc(_$hash, currencyName.hashCode);
    _$hash = $jc(_$hash, currencyCode.hashCode);
    _$hash = $jc(_$hash, currencySymbol.hashCode);
    _$hash = $jc(_$hash, currencyDecimalPlaces.hashCode);
    _$hash = $jc(_$hash, accountCurrencyId.hashCode);
    _$hash = $jc(_$hash, accountCurrencyName.hashCode);
    _$hash = $jc(_$hash, accountCurrencyCode.hashCode);
    _$hash = $jc(_$hash, accountCurrencySymbol.hashCode);
    _$hash = $jc(_$hash, accountCurrencyDecimalPlaces.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'AutocompleteAccount')
          ..add('id', id)
          ..add('name', name)
          ..add('nameWithBalance', nameWithBalance)
          ..add('active', active)
          ..add('type', type)
          ..add('currencyId', currencyId)
          ..add('currencyName', currencyName)
          ..add('currencyCode', currencyCode)
          ..add('currencySymbol', currencySymbol)
          ..add('currencyDecimalPlaces', currencyDecimalPlaces)
          ..add('accountCurrencyId', accountCurrencyId)
          ..add('accountCurrencyName', accountCurrencyName)
          ..add('accountCurrencyCode', accountCurrencyCode)
          ..add('accountCurrencySymbol', accountCurrencySymbol)
          ..add('accountCurrencyDecimalPlaces', accountCurrencyDecimalPlaces))
        .toString();
  }
}

class AutocompleteAccountBuilder
    implements Builder<AutocompleteAccount, AutocompleteAccountBuilder> {
  _$AutocompleteAccount? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  String? _nameWithBalance;
  String? get nameWithBalance => _$this._nameWithBalance;
  set nameWithBalance(String? nameWithBalance) =>
      _$this._nameWithBalance = nameWithBalance;

  bool? _active;
  bool? get active => _$this._active;
  set active(bool? active) => _$this._active = active;

  String? _type;
  String? get type => _$this._type;
  set type(String? type) => _$this._type = type;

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

  String? _accountCurrencyId;
  String? get accountCurrencyId => _$this._accountCurrencyId;
  set accountCurrencyId(String? accountCurrencyId) =>
      _$this._accountCurrencyId = accountCurrencyId;

  String? _accountCurrencyName;
  String? get accountCurrencyName => _$this._accountCurrencyName;
  set accountCurrencyName(String? accountCurrencyName) =>
      _$this._accountCurrencyName = accountCurrencyName;

  String? _accountCurrencyCode;
  String? get accountCurrencyCode => _$this._accountCurrencyCode;
  set accountCurrencyCode(String? accountCurrencyCode) =>
      _$this._accountCurrencyCode = accountCurrencyCode;

  String? _accountCurrencySymbol;
  String? get accountCurrencySymbol => _$this._accountCurrencySymbol;
  set accountCurrencySymbol(String? accountCurrencySymbol) =>
      _$this._accountCurrencySymbol = accountCurrencySymbol;

  int? _accountCurrencyDecimalPlaces;
  int? get accountCurrencyDecimalPlaces => _$this._accountCurrencyDecimalPlaces;
  set accountCurrencyDecimalPlaces(int? accountCurrencyDecimalPlaces) =>
      _$this._accountCurrencyDecimalPlaces = accountCurrencyDecimalPlaces;

  AutocompleteAccountBuilder() {
    AutocompleteAccount._defaults(this);
  }

  AutocompleteAccountBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _name = $v.name;
      _nameWithBalance = $v.nameWithBalance;
      _active = $v.active;
      _type = $v.type;
      _currencyId = $v.currencyId;
      _currencyName = $v.currencyName;
      _currencyCode = $v.currencyCode;
      _currencySymbol = $v.currencySymbol;
      _currencyDecimalPlaces = $v.currencyDecimalPlaces;
      _accountCurrencyId = $v.accountCurrencyId;
      _accountCurrencyName = $v.accountCurrencyName;
      _accountCurrencyCode = $v.accountCurrencyCode;
      _accountCurrencySymbol = $v.accountCurrencySymbol;
      _accountCurrencyDecimalPlaces = $v.accountCurrencyDecimalPlaces;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(AutocompleteAccount other) {
    _$v = other as _$AutocompleteAccount;
  }

  @override
  void update(void Function(AutocompleteAccountBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  AutocompleteAccount build() => _build();

  _$AutocompleteAccount _build() {
    final _$result = _$v ??
        _$AutocompleteAccount._(
          id: BuiltValueNullFieldError.checkNotNull(
              id, r'AutocompleteAccount', 'id'),
          name: BuiltValueNullFieldError.checkNotNull(
              name, r'AutocompleteAccount', 'name'),
          nameWithBalance: BuiltValueNullFieldError.checkNotNull(
              nameWithBalance, r'AutocompleteAccount', 'nameWithBalance'),
          active: active,
          type: BuiltValueNullFieldError.checkNotNull(
              type, r'AutocompleteAccount', 'type'),
          currencyId: BuiltValueNullFieldError.checkNotNull(
              currencyId, r'AutocompleteAccount', 'currencyId'),
          currencyName: BuiltValueNullFieldError.checkNotNull(
              currencyName, r'AutocompleteAccount', 'currencyName'),
          currencyCode: BuiltValueNullFieldError.checkNotNull(
              currencyCode, r'AutocompleteAccount', 'currencyCode'),
          currencySymbol: BuiltValueNullFieldError.checkNotNull(
              currencySymbol, r'AutocompleteAccount', 'currencySymbol'),
          currencyDecimalPlaces: BuiltValueNullFieldError.checkNotNull(
              currencyDecimalPlaces,
              r'AutocompleteAccount',
              'currencyDecimalPlaces'),
          accountCurrencyId: accountCurrencyId,
          accountCurrencyName: accountCurrencyName,
          accountCurrencyCode: accountCurrencyCode,
          accountCurrencySymbol: accountCurrencySymbol,
          accountCurrencyDecimalPlaces: accountCurrencyDecimalPlaces,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
