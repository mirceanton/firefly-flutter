// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'autocomplete_piggy_balance.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$AutocompletePiggyBalance extends AutocompletePiggyBalance {
  @override
  final String id;
  @override
  final String name;
  @override
  final String? nameWithBalance;
  @override
  final String? currencyId;
  @override
  final String? currencyCode;
  @override
  final String? currencySymbol;
  @override
  final int? currencyDecimalPlaces;
  @override
  final String? objectGroupId;
  @override
  final String? objectGroupTitle;

  factory _$AutocompletePiggyBalance(
          [void Function(AutocompletePiggyBalanceBuilder)? updates]) =>
      (AutocompletePiggyBalanceBuilder()..update(updates))._build();

  _$AutocompletePiggyBalance._(
      {required this.id,
      required this.name,
      this.nameWithBalance,
      this.currencyId,
      this.currencyCode,
      this.currencySymbol,
      this.currencyDecimalPlaces,
      this.objectGroupId,
      this.objectGroupTitle})
      : super._();
  @override
  AutocompletePiggyBalance rebuild(
          void Function(AutocompletePiggyBalanceBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  AutocompletePiggyBalanceBuilder toBuilder() =>
      AutocompletePiggyBalanceBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is AutocompletePiggyBalance &&
        id == other.id &&
        name == other.name &&
        nameWithBalance == other.nameWithBalance &&
        currencyId == other.currencyId &&
        currencyCode == other.currencyCode &&
        currencySymbol == other.currencySymbol &&
        currencyDecimalPlaces == other.currencyDecimalPlaces &&
        objectGroupId == other.objectGroupId &&
        objectGroupTitle == other.objectGroupTitle;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, nameWithBalance.hashCode);
    _$hash = $jc(_$hash, currencyId.hashCode);
    _$hash = $jc(_$hash, currencyCode.hashCode);
    _$hash = $jc(_$hash, currencySymbol.hashCode);
    _$hash = $jc(_$hash, currencyDecimalPlaces.hashCode);
    _$hash = $jc(_$hash, objectGroupId.hashCode);
    _$hash = $jc(_$hash, objectGroupTitle.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'AutocompletePiggyBalance')
          ..add('id', id)
          ..add('name', name)
          ..add('nameWithBalance', nameWithBalance)
          ..add('currencyId', currencyId)
          ..add('currencyCode', currencyCode)
          ..add('currencySymbol', currencySymbol)
          ..add('currencyDecimalPlaces', currencyDecimalPlaces)
          ..add('objectGroupId', objectGroupId)
          ..add('objectGroupTitle', objectGroupTitle))
        .toString();
  }
}

class AutocompletePiggyBalanceBuilder
    implements
        Builder<AutocompletePiggyBalance, AutocompletePiggyBalanceBuilder> {
  _$AutocompletePiggyBalance? _$v;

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

  String? _currencyId;
  String? get currencyId => _$this._currencyId;
  set currencyId(String? currencyId) => _$this._currencyId = currencyId;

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

  String? _objectGroupId;
  String? get objectGroupId => _$this._objectGroupId;
  set objectGroupId(String? objectGroupId) =>
      _$this._objectGroupId = objectGroupId;

  String? _objectGroupTitle;
  String? get objectGroupTitle => _$this._objectGroupTitle;
  set objectGroupTitle(String? objectGroupTitle) =>
      _$this._objectGroupTitle = objectGroupTitle;

  AutocompletePiggyBalanceBuilder() {
    AutocompletePiggyBalance._defaults(this);
  }

  AutocompletePiggyBalanceBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _name = $v.name;
      _nameWithBalance = $v.nameWithBalance;
      _currencyId = $v.currencyId;
      _currencyCode = $v.currencyCode;
      _currencySymbol = $v.currencySymbol;
      _currencyDecimalPlaces = $v.currencyDecimalPlaces;
      _objectGroupId = $v.objectGroupId;
      _objectGroupTitle = $v.objectGroupTitle;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(AutocompletePiggyBalance other) {
    _$v = other as _$AutocompletePiggyBalance;
  }

  @override
  void update(void Function(AutocompletePiggyBalanceBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  AutocompletePiggyBalance build() => _build();

  _$AutocompletePiggyBalance _build() {
    final _$result = _$v ??
        _$AutocompletePiggyBalance._(
          id: BuiltValueNullFieldError.checkNotNull(
              id, r'AutocompletePiggyBalance', 'id'),
          name: BuiltValueNullFieldError.checkNotNull(
              name, r'AutocompletePiggyBalance', 'name'),
          nameWithBalance: nameWithBalance,
          currencyId: currencyId,
          currencyCode: currencyCode,
          currencySymbol: currencySymbol,
          currencyDecimalPlaces: currencyDecimalPlaces,
          objectGroupId: objectGroupId,
          objectGroupTitle: objectGroupTitle,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
