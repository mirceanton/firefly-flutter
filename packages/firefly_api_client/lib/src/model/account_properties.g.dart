// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'account_properties.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$AccountProperties extends AccountProperties {
  @override
  final DateTime? createdAt;
  @override
  final DateTime? updatedAt;
  @override
  final bool? active;
  @override
  final int? order;
  @override
  final String name;
  @override
  final ShortAccountTypeProperty type;
  @override
  final AccountRoleProperty? accountRole;
  @override
  final String? objectGroupId;
  @override
  final int? objectGroupOrder;
  @override
  final String? objectGroupTitle;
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
  final String? currentBalance;
  @override
  final String? pcCurrentBalance;
  @override
  final String? balanceDifference;
  @override
  final String? pcBalanceDifference;
  @override
  final String? openingBalance;
  @override
  final String? pcOpeningBalance;
  @override
  final String? virtualBalance;
  @override
  final String? pcVirtualBalance;
  @override
  final String? debtAmount;
  @override
  final String? pcDebtAmount;
  @override
  final DateTime? currentBalanceDate;
  @override
  final String? notes;
  @override
  final DateTime? monthlyPaymentDate;
  @override
  final CreditCardTypeProperty? creditCardType;
  @override
  final String? accountNumber;
  @override
  final String? iban;
  @override
  final String? bic;
  @override
  final DateTime? openingBalanceDate;
  @override
  final LiabilityTypeProperty? liabilityType;
  @override
  final LiabilityDirectionProperty? liabilityDirection;
  @override
  final String? interest;
  @override
  final InterestPeriodProperty? interestPeriod;
  @override
  final bool? includeNetWorth;
  @override
  final double? longitude;
  @override
  final double? latitude;
  @override
  final int? zoomLevel;
  @override
  final DateTime? lastActivity;

  factory _$AccountProperties(
          [void Function(AccountPropertiesBuilder)? updates]) =>
      (AccountPropertiesBuilder()..update(updates))._build();

  _$AccountProperties._(
      {this.createdAt,
      this.updatedAt,
      this.active,
      this.order,
      required this.name,
      required this.type,
      this.accountRole,
      this.objectGroupId,
      this.objectGroupOrder,
      this.objectGroupTitle,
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
      this.currentBalance,
      this.pcCurrentBalance,
      this.balanceDifference,
      this.pcBalanceDifference,
      this.openingBalance,
      this.pcOpeningBalance,
      this.virtualBalance,
      this.pcVirtualBalance,
      this.debtAmount,
      this.pcDebtAmount,
      this.currentBalanceDate,
      this.notes,
      this.monthlyPaymentDate,
      this.creditCardType,
      this.accountNumber,
      this.iban,
      this.bic,
      this.openingBalanceDate,
      this.liabilityType,
      this.liabilityDirection,
      this.interest,
      this.interestPeriod,
      this.includeNetWorth,
      this.longitude,
      this.latitude,
      this.zoomLevel,
      this.lastActivity})
      : super._();
  @override
  AccountProperties rebuild(void Function(AccountPropertiesBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  AccountPropertiesBuilder toBuilder() =>
      AccountPropertiesBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is AccountProperties &&
        createdAt == other.createdAt &&
        updatedAt == other.updatedAt &&
        active == other.active &&
        order == other.order &&
        name == other.name &&
        type == other.type &&
        accountRole == other.accountRole &&
        objectGroupId == other.objectGroupId &&
        objectGroupOrder == other.objectGroupOrder &&
        objectGroupTitle == other.objectGroupTitle &&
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
        currentBalance == other.currentBalance &&
        pcCurrentBalance == other.pcCurrentBalance &&
        balanceDifference == other.balanceDifference &&
        pcBalanceDifference == other.pcBalanceDifference &&
        openingBalance == other.openingBalance &&
        pcOpeningBalance == other.pcOpeningBalance &&
        virtualBalance == other.virtualBalance &&
        pcVirtualBalance == other.pcVirtualBalance &&
        debtAmount == other.debtAmount &&
        pcDebtAmount == other.pcDebtAmount &&
        currentBalanceDate == other.currentBalanceDate &&
        notes == other.notes &&
        monthlyPaymentDate == other.monthlyPaymentDate &&
        creditCardType == other.creditCardType &&
        accountNumber == other.accountNumber &&
        iban == other.iban &&
        bic == other.bic &&
        openingBalanceDate == other.openingBalanceDate &&
        liabilityType == other.liabilityType &&
        liabilityDirection == other.liabilityDirection &&
        interest == other.interest &&
        interestPeriod == other.interestPeriod &&
        includeNetWorth == other.includeNetWorth &&
        longitude == other.longitude &&
        latitude == other.latitude &&
        zoomLevel == other.zoomLevel &&
        lastActivity == other.lastActivity;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, createdAt.hashCode);
    _$hash = $jc(_$hash, updatedAt.hashCode);
    _$hash = $jc(_$hash, active.hashCode);
    _$hash = $jc(_$hash, order.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, type.hashCode);
    _$hash = $jc(_$hash, accountRole.hashCode);
    _$hash = $jc(_$hash, objectGroupId.hashCode);
    _$hash = $jc(_$hash, objectGroupOrder.hashCode);
    _$hash = $jc(_$hash, objectGroupTitle.hashCode);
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
    _$hash = $jc(_$hash, currentBalance.hashCode);
    _$hash = $jc(_$hash, pcCurrentBalance.hashCode);
    _$hash = $jc(_$hash, balanceDifference.hashCode);
    _$hash = $jc(_$hash, pcBalanceDifference.hashCode);
    _$hash = $jc(_$hash, openingBalance.hashCode);
    _$hash = $jc(_$hash, pcOpeningBalance.hashCode);
    _$hash = $jc(_$hash, virtualBalance.hashCode);
    _$hash = $jc(_$hash, pcVirtualBalance.hashCode);
    _$hash = $jc(_$hash, debtAmount.hashCode);
    _$hash = $jc(_$hash, pcDebtAmount.hashCode);
    _$hash = $jc(_$hash, currentBalanceDate.hashCode);
    _$hash = $jc(_$hash, notes.hashCode);
    _$hash = $jc(_$hash, monthlyPaymentDate.hashCode);
    _$hash = $jc(_$hash, creditCardType.hashCode);
    _$hash = $jc(_$hash, accountNumber.hashCode);
    _$hash = $jc(_$hash, iban.hashCode);
    _$hash = $jc(_$hash, bic.hashCode);
    _$hash = $jc(_$hash, openingBalanceDate.hashCode);
    _$hash = $jc(_$hash, liabilityType.hashCode);
    _$hash = $jc(_$hash, liabilityDirection.hashCode);
    _$hash = $jc(_$hash, interest.hashCode);
    _$hash = $jc(_$hash, interestPeriod.hashCode);
    _$hash = $jc(_$hash, includeNetWorth.hashCode);
    _$hash = $jc(_$hash, longitude.hashCode);
    _$hash = $jc(_$hash, latitude.hashCode);
    _$hash = $jc(_$hash, zoomLevel.hashCode);
    _$hash = $jc(_$hash, lastActivity.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'AccountProperties')
          ..add('createdAt', createdAt)
          ..add('updatedAt', updatedAt)
          ..add('active', active)
          ..add('order', order)
          ..add('name', name)
          ..add('type', type)
          ..add('accountRole', accountRole)
          ..add('objectGroupId', objectGroupId)
          ..add('objectGroupOrder', objectGroupOrder)
          ..add('objectGroupTitle', objectGroupTitle)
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
          ..add('currentBalance', currentBalance)
          ..add('pcCurrentBalance', pcCurrentBalance)
          ..add('balanceDifference', balanceDifference)
          ..add('pcBalanceDifference', pcBalanceDifference)
          ..add('openingBalance', openingBalance)
          ..add('pcOpeningBalance', pcOpeningBalance)
          ..add('virtualBalance', virtualBalance)
          ..add('pcVirtualBalance', pcVirtualBalance)
          ..add('debtAmount', debtAmount)
          ..add('pcDebtAmount', pcDebtAmount)
          ..add('currentBalanceDate', currentBalanceDate)
          ..add('notes', notes)
          ..add('monthlyPaymentDate', monthlyPaymentDate)
          ..add('creditCardType', creditCardType)
          ..add('accountNumber', accountNumber)
          ..add('iban', iban)
          ..add('bic', bic)
          ..add('openingBalanceDate', openingBalanceDate)
          ..add('liabilityType', liabilityType)
          ..add('liabilityDirection', liabilityDirection)
          ..add('interest', interest)
          ..add('interestPeriod', interestPeriod)
          ..add('includeNetWorth', includeNetWorth)
          ..add('longitude', longitude)
          ..add('latitude', latitude)
          ..add('zoomLevel', zoomLevel)
          ..add('lastActivity', lastActivity))
        .toString();
  }
}

class AccountPropertiesBuilder
    implements Builder<AccountProperties, AccountPropertiesBuilder> {
  _$AccountProperties? _$v;

  DateTime? _createdAt;
  DateTime? get createdAt => _$this._createdAt;
  set createdAt(DateTime? createdAt) => _$this._createdAt = createdAt;

  DateTime? _updatedAt;
  DateTime? get updatedAt => _$this._updatedAt;
  set updatedAt(DateTime? updatedAt) => _$this._updatedAt = updatedAt;

  bool? _active;
  bool? get active => _$this._active;
  set active(bool? active) => _$this._active = active;

  int? _order;
  int? get order => _$this._order;
  set order(int? order) => _$this._order = order;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  ShortAccountTypeProperty? _type;
  ShortAccountTypeProperty? get type => _$this._type;
  set type(ShortAccountTypeProperty? type) => _$this._type = type;

  AccountRoleProperty? _accountRole;
  AccountRoleProperty? get accountRole => _$this._accountRole;
  set accountRole(AccountRoleProperty? accountRole) =>
      _$this._accountRole = accountRole;

  String? _objectGroupId;
  String? get objectGroupId => _$this._objectGroupId;
  set objectGroupId(String? objectGroupId) =>
      _$this._objectGroupId = objectGroupId;

  int? _objectGroupOrder;
  int? get objectGroupOrder => _$this._objectGroupOrder;
  set objectGroupOrder(int? objectGroupOrder) =>
      _$this._objectGroupOrder = objectGroupOrder;

  String? _objectGroupTitle;
  String? get objectGroupTitle => _$this._objectGroupTitle;
  set objectGroupTitle(String? objectGroupTitle) =>
      _$this._objectGroupTitle = objectGroupTitle;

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

  String? _currentBalance;
  String? get currentBalance => _$this._currentBalance;
  set currentBalance(String? currentBalance) =>
      _$this._currentBalance = currentBalance;

  String? _pcCurrentBalance;
  String? get pcCurrentBalance => _$this._pcCurrentBalance;
  set pcCurrentBalance(String? pcCurrentBalance) =>
      _$this._pcCurrentBalance = pcCurrentBalance;

  String? _balanceDifference;
  String? get balanceDifference => _$this._balanceDifference;
  set balanceDifference(String? balanceDifference) =>
      _$this._balanceDifference = balanceDifference;

  String? _pcBalanceDifference;
  String? get pcBalanceDifference => _$this._pcBalanceDifference;
  set pcBalanceDifference(String? pcBalanceDifference) =>
      _$this._pcBalanceDifference = pcBalanceDifference;

  String? _openingBalance;
  String? get openingBalance => _$this._openingBalance;
  set openingBalance(String? openingBalance) =>
      _$this._openingBalance = openingBalance;

  String? _pcOpeningBalance;
  String? get pcOpeningBalance => _$this._pcOpeningBalance;
  set pcOpeningBalance(String? pcOpeningBalance) =>
      _$this._pcOpeningBalance = pcOpeningBalance;

  String? _virtualBalance;
  String? get virtualBalance => _$this._virtualBalance;
  set virtualBalance(String? virtualBalance) =>
      _$this._virtualBalance = virtualBalance;

  String? _pcVirtualBalance;
  String? get pcVirtualBalance => _$this._pcVirtualBalance;
  set pcVirtualBalance(String? pcVirtualBalance) =>
      _$this._pcVirtualBalance = pcVirtualBalance;

  String? _debtAmount;
  String? get debtAmount => _$this._debtAmount;
  set debtAmount(String? debtAmount) => _$this._debtAmount = debtAmount;

  String? _pcDebtAmount;
  String? get pcDebtAmount => _$this._pcDebtAmount;
  set pcDebtAmount(String? pcDebtAmount) => _$this._pcDebtAmount = pcDebtAmount;

  DateTime? _currentBalanceDate;
  DateTime? get currentBalanceDate => _$this._currentBalanceDate;
  set currentBalanceDate(DateTime? currentBalanceDate) =>
      _$this._currentBalanceDate = currentBalanceDate;

  String? _notes;
  String? get notes => _$this._notes;
  set notes(String? notes) => _$this._notes = notes;

  DateTime? _monthlyPaymentDate;
  DateTime? get monthlyPaymentDate => _$this._monthlyPaymentDate;
  set monthlyPaymentDate(DateTime? monthlyPaymentDate) =>
      _$this._monthlyPaymentDate = monthlyPaymentDate;

  CreditCardTypeProperty? _creditCardType;
  CreditCardTypeProperty? get creditCardType => _$this._creditCardType;
  set creditCardType(CreditCardTypeProperty? creditCardType) =>
      _$this._creditCardType = creditCardType;

  String? _accountNumber;
  String? get accountNumber => _$this._accountNumber;
  set accountNumber(String? accountNumber) =>
      _$this._accountNumber = accountNumber;

  String? _iban;
  String? get iban => _$this._iban;
  set iban(String? iban) => _$this._iban = iban;

  String? _bic;
  String? get bic => _$this._bic;
  set bic(String? bic) => _$this._bic = bic;

  DateTime? _openingBalanceDate;
  DateTime? get openingBalanceDate => _$this._openingBalanceDate;
  set openingBalanceDate(DateTime? openingBalanceDate) =>
      _$this._openingBalanceDate = openingBalanceDate;

  LiabilityTypeProperty? _liabilityType;
  LiabilityTypeProperty? get liabilityType => _$this._liabilityType;
  set liabilityType(LiabilityTypeProperty? liabilityType) =>
      _$this._liabilityType = liabilityType;

  LiabilityDirectionProperty? _liabilityDirection;
  LiabilityDirectionProperty? get liabilityDirection =>
      _$this._liabilityDirection;
  set liabilityDirection(LiabilityDirectionProperty? liabilityDirection) =>
      _$this._liabilityDirection = liabilityDirection;

  String? _interest;
  String? get interest => _$this._interest;
  set interest(String? interest) => _$this._interest = interest;

  InterestPeriodProperty? _interestPeriod;
  InterestPeriodProperty? get interestPeriod => _$this._interestPeriod;
  set interestPeriod(InterestPeriodProperty? interestPeriod) =>
      _$this._interestPeriod = interestPeriod;

  bool? _includeNetWorth;
  bool? get includeNetWorth => _$this._includeNetWorth;
  set includeNetWorth(bool? includeNetWorth) =>
      _$this._includeNetWorth = includeNetWorth;

  double? _longitude;
  double? get longitude => _$this._longitude;
  set longitude(double? longitude) => _$this._longitude = longitude;

  double? _latitude;
  double? get latitude => _$this._latitude;
  set latitude(double? latitude) => _$this._latitude = latitude;

  int? _zoomLevel;
  int? get zoomLevel => _$this._zoomLevel;
  set zoomLevel(int? zoomLevel) => _$this._zoomLevel = zoomLevel;

  DateTime? _lastActivity;
  DateTime? get lastActivity => _$this._lastActivity;
  set lastActivity(DateTime? lastActivity) =>
      _$this._lastActivity = lastActivity;

  AccountPropertiesBuilder() {
    AccountProperties._defaults(this);
  }

  AccountPropertiesBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _createdAt = $v.createdAt;
      _updatedAt = $v.updatedAt;
      _active = $v.active;
      _order = $v.order;
      _name = $v.name;
      _type = $v.type;
      _accountRole = $v.accountRole;
      _objectGroupId = $v.objectGroupId;
      _objectGroupOrder = $v.objectGroupOrder;
      _objectGroupTitle = $v.objectGroupTitle;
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
      _currentBalance = $v.currentBalance;
      _pcCurrentBalance = $v.pcCurrentBalance;
      _balanceDifference = $v.balanceDifference;
      _pcBalanceDifference = $v.pcBalanceDifference;
      _openingBalance = $v.openingBalance;
      _pcOpeningBalance = $v.pcOpeningBalance;
      _virtualBalance = $v.virtualBalance;
      _pcVirtualBalance = $v.pcVirtualBalance;
      _debtAmount = $v.debtAmount;
      _pcDebtAmount = $v.pcDebtAmount;
      _currentBalanceDate = $v.currentBalanceDate;
      _notes = $v.notes;
      _monthlyPaymentDate = $v.monthlyPaymentDate;
      _creditCardType = $v.creditCardType;
      _accountNumber = $v.accountNumber;
      _iban = $v.iban;
      _bic = $v.bic;
      _openingBalanceDate = $v.openingBalanceDate;
      _liabilityType = $v.liabilityType;
      _liabilityDirection = $v.liabilityDirection;
      _interest = $v.interest;
      _interestPeriod = $v.interestPeriod;
      _includeNetWorth = $v.includeNetWorth;
      _longitude = $v.longitude;
      _latitude = $v.latitude;
      _zoomLevel = $v.zoomLevel;
      _lastActivity = $v.lastActivity;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(AccountProperties other) {
    _$v = other as _$AccountProperties;
  }

  @override
  void update(void Function(AccountPropertiesBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  AccountProperties build() => _build();

  _$AccountProperties _build() {
    final _$result = _$v ??
        _$AccountProperties._(
          createdAt: createdAt,
          updatedAt: updatedAt,
          active: active,
          order: order,
          name: BuiltValueNullFieldError.checkNotNull(
              name, r'AccountProperties', 'name'),
          type: BuiltValueNullFieldError.checkNotNull(
              type, r'AccountProperties', 'type'),
          accountRole: accountRole,
          objectGroupId: objectGroupId,
          objectGroupOrder: objectGroupOrder,
          objectGroupTitle: objectGroupTitle,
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
          currentBalance: currentBalance,
          pcCurrentBalance: pcCurrentBalance,
          balanceDifference: balanceDifference,
          pcBalanceDifference: pcBalanceDifference,
          openingBalance: openingBalance,
          pcOpeningBalance: pcOpeningBalance,
          virtualBalance: virtualBalance,
          pcVirtualBalance: pcVirtualBalance,
          debtAmount: debtAmount,
          pcDebtAmount: pcDebtAmount,
          currentBalanceDate: currentBalanceDate,
          notes: notes,
          monthlyPaymentDate: monthlyPaymentDate,
          creditCardType: creditCardType,
          accountNumber: accountNumber,
          iban: iban,
          bic: bic,
          openingBalanceDate: openingBalanceDate,
          liabilityType: liabilityType,
          liabilityDirection: liabilityDirection,
          interest: interest,
          interestPeriod: interestPeriod,
          includeNetWorth: includeNetWorth,
          longitude: longitude,
          latitude: latitude,
          zoomLevel: zoomLevel,
          lastActivity: lastActivity,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
