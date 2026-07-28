// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'account_store.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$AccountStore extends AccountStore {
  @override
  final String name;
  @override
  final ShortAccountTypeProperty type;
  @override
  final String? iban;
  @override
  final String? bic;
  @override
  final String? accountNumber;
  @override
  final String? openingBalance;
  @override
  final DateTime? openingBalanceDate;
  @override
  final String? virtualBalance;
  @override
  final String? currencyId;
  @override
  final String? currencyCode;
  @override
  final bool? active;
  @override
  final int? order;
  @override
  final bool? includeNetWorth;
  @override
  final AccountRoleProperty? accountRole;
  @override
  final CreditCardTypeProperty? creditCardType;
  @override
  final DateTime? monthlyPaymentDate;
  @override
  final LiabilityTypeProperty? liabilityType;
  @override
  final LiabilityDirectionProperty? liabilityDirection;
  @override
  final String? interest;
  @override
  final InterestPeriodProperty? interestPeriod;
  @override
  final String? notes;
  @override
  final double? latitude;
  @override
  final double? longitude;
  @override
  final int? zoomLevel;

  factory _$AccountStore([void Function(AccountStoreBuilder)? updates]) =>
      (AccountStoreBuilder()..update(updates))._build();

  _$AccountStore._(
      {required this.name,
      required this.type,
      this.iban,
      this.bic,
      this.accountNumber,
      this.openingBalance,
      this.openingBalanceDate,
      this.virtualBalance,
      this.currencyId,
      this.currencyCode,
      this.active,
      this.order,
      this.includeNetWorth,
      this.accountRole,
      this.creditCardType,
      this.monthlyPaymentDate,
      this.liabilityType,
      this.liabilityDirection,
      this.interest,
      this.interestPeriod,
      this.notes,
      this.latitude,
      this.longitude,
      this.zoomLevel})
      : super._();
  @override
  AccountStore rebuild(void Function(AccountStoreBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  AccountStoreBuilder toBuilder() => AccountStoreBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is AccountStore &&
        name == other.name &&
        type == other.type &&
        iban == other.iban &&
        bic == other.bic &&
        accountNumber == other.accountNumber &&
        openingBalance == other.openingBalance &&
        openingBalanceDate == other.openingBalanceDate &&
        virtualBalance == other.virtualBalance &&
        currencyId == other.currencyId &&
        currencyCode == other.currencyCode &&
        active == other.active &&
        order == other.order &&
        includeNetWorth == other.includeNetWorth &&
        accountRole == other.accountRole &&
        creditCardType == other.creditCardType &&
        monthlyPaymentDate == other.monthlyPaymentDate &&
        liabilityType == other.liabilityType &&
        liabilityDirection == other.liabilityDirection &&
        interest == other.interest &&
        interestPeriod == other.interestPeriod &&
        notes == other.notes &&
        latitude == other.latitude &&
        longitude == other.longitude &&
        zoomLevel == other.zoomLevel;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, type.hashCode);
    _$hash = $jc(_$hash, iban.hashCode);
    _$hash = $jc(_$hash, bic.hashCode);
    _$hash = $jc(_$hash, accountNumber.hashCode);
    _$hash = $jc(_$hash, openingBalance.hashCode);
    _$hash = $jc(_$hash, openingBalanceDate.hashCode);
    _$hash = $jc(_$hash, virtualBalance.hashCode);
    _$hash = $jc(_$hash, currencyId.hashCode);
    _$hash = $jc(_$hash, currencyCode.hashCode);
    _$hash = $jc(_$hash, active.hashCode);
    _$hash = $jc(_$hash, order.hashCode);
    _$hash = $jc(_$hash, includeNetWorth.hashCode);
    _$hash = $jc(_$hash, accountRole.hashCode);
    _$hash = $jc(_$hash, creditCardType.hashCode);
    _$hash = $jc(_$hash, monthlyPaymentDate.hashCode);
    _$hash = $jc(_$hash, liabilityType.hashCode);
    _$hash = $jc(_$hash, liabilityDirection.hashCode);
    _$hash = $jc(_$hash, interest.hashCode);
    _$hash = $jc(_$hash, interestPeriod.hashCode);
    _$hash = $jc(_$hash, notes.hashCode);
    _$hash = $jc(_$hash, latitude.hashCode);
    _$hash = $jc(_$hash, longitude.hashCode);
    _$hash = $jc(_$hash, zoomLevel.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'AccountStore')
          ..add('name', name)
          ..add('type', type)
          ..add('iban', iban)
          ..add('bic', bic)
          ..add('accountNumber', accountNumber)
          ..add('openingBalance', openingBalance)
          ..add('openingBalanceDate', openingBalanceDate)
          ..add('virtualBalance', virtualBalance)
          ..add('currencyId', currencyId)
          ..add('currencyCode', currencyCode)
          ..add('active', active)
          ..add('order', order)
          ..add('includeNetWorth', includeNetWorth)
          ..add('accountRole', accountRole)
          ..add('creditCardType', creditCardType)
          ..add('monthlyPaymentDate', monthlyPaymentDate)
          ..add('liabilityType', liabilityType)
          ..add('liabilityDirection', liabilityDirection)
          ..add('interest', interest)
          ..add('interestPeriod', interestPeriod)
          ..add('notes', notes)
          ..add('latitude', latitude)
          ..add('longitude', longitude)
          ..add('zoomLevel', zoomLevel))
        .toString();
  }
}

class AccountStoreBuilder
    implements Builder<AccountStore, AccountStoreBuilder> {
  _$AccountStore? _$v;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  ShortAccountTypeProperty? _type;
  ShortAccountTypeProperty? get type => _$this._type;
  set type(ShortAccountTypeProperty? type) => _$this._type = type;

  String? _iban;
  String? get iban => _$this._iban;
  set iban(String? iban) => _$this._iban = iban;

  String? _bic;
  String? get bic => _$this._bic;
  set bic(String? bic) => _$this._bic = bic;

  String? _accountNumber;
  String? get accountNumber => _$this._accountNumber;
  set accountNumber(String? accountNumber) =>
      _$this._accountNumber = accountNumber;

  String? _openingBalance;
  String? get openingBalance => _$this._openingBalance;
  set openingBalance(String? openingBalance) =>
      _$this._openingBalance = openingBalance;

  DateTime? _openingBalanceDate;
  DateTime? get openingBalanceDate => _$this._openingBalanceDate;
  set openingBalanceDate(DateTime? openingBalanceDate) =>
      _$this._openingBalanceDate = openingBalanceDate;

  String? _virtualBalance;
  String? get virtualBalance => _$this._virtualBalance;
  set virtualBalance(String? virtualBalance) =>
      _$this._virtualBalance = virtualBalance;

  String? _currencyId;
  String? get currencyId => _$this._currencyId;
  set currencyId(String? currencyId) => _$this._currencyId = currencyId;

  String? _currencyCode;
  String? get currencyCode => _$this._currencyCode;
  set currencyCode(String? currencyCode) => _$this._currencyCode = currencyCode;

  bool? _active;
  bool? get active => _$this._active;
  set active(bool? active) => _$this._active = active;

  int? _order;
  int? get order => _$this._order;
  set order(int? order) => _$this._order = order;

  bool? _includeNetWorth;
  bool? get includeNetWorth => _$this._includeNetWorth;
  set includeNetWorth(bool? includeNetWorth) =>
      _$this._includeNetWorth = includeNetWorth;

  AccountRoleProperty? _accountRole;
  AccountRoleProperty? get accountRole => _$this._accountRole;
  set accountRole(AccountRoleProperty? accountRole) =>
      _$this._accountRole = accountRole;

  CreditCardTypeProperty? _creditCardType;
  CreditCardTypeProperty? get creditCardType => _$this._creditCardType;
  set creditCardType(CreditCardTypeProperty? creditCardType) =>
      _$this._creditCardType = creditCardType;

  DateTime? _monthlyPaymentDate;
  DateTime? get monthlyPaymentDate => _$this._monthlyPaymentDate;
  set monthlyPaymentDate(DateTime? monthlyPaymentDate) =>
      _$this._monthlyPaymentDate = monthlyPaymentDate;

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

  String? _notes;
  String? get notes => _$this._notes;
  set notes(String? notes) => _$this._notes = notes;

  double? _latitude;
  double? get latitude => _$this._latitude;
  set latitude(double? latitude) => _$this._latitude = latitude;

  double? _longitude;
  double? get longitude => _$this._longitude;
  set longitude(double? longitude) => _$this._longitude = longitude;

  int? _zoomLevel;
  int? get zoomLevel => _$this._zoomLevel;
  set zoomLevel(int? zoomLevel) => _$this._zoomLevel = zoomLevel;

  AccountStoreBuilder() {
    AccountStore._defaults(this);
  }

  AccountStoreBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _name = $v.name;
      _type = $v.type;
      _iban = $v.iban;
      _bic = $v.bic;
      _accountNumber = $v.accountNumber;
      _openingBalance = $v.openingBalance;
      _openingBalanceDate = $v.openingBalanceDate;
      _virtualBalance = $v.virtualBalance;
      _currencyId = $v.currencyId;
      _currencyCode = $v.currencyCode;
      _active = $v.active;
      _order = $v.order;
      _includeNetWorth = $v.includeNetWorth;
      _accountRole = $v.accountRole;
      _creditCardType = $v.creditCardType;
      _monthlyPaymentDate = $v.monthlyPaymentDate;
      _liabilityType = $v.liabilityType;
      _liabilityDirection = $v.liabilityDirection;
      _interest = $v.interest;
      _interestPeriod = $v.interestPeriod;
      _notes = $v.notes;
      _latitude = $v.latitude;
      _longitude = $v.longitude;
      _zoomLevel = $v.zoomLevel;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(AccountStore other) {
    _$v = other as _$AccountStore;
  }

  @override
  void update(void Function(AccountStoreBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  AccountStore build() => _build();

  _$AccountStore _build() {
    final _$result = _$v ??
        _$AccountStore._(
          name: BuiltValueNullFieldError.checkNotNull(
              name, r'AccountStore', 'name'),
          type: BuiltValueNullFieldError.checkNotNull(
              type, r'AccountStore', 'type'),
          iban: iban,
          bic: bic,
          accountNumber: accountNumber,
          openingBalance: openingBalance,
          openingBalanceDate: openingBalanceDate,
          virtualBalance: virtualBalance,
          currencyId: currencyId,
          currencyCode: currencyCode,
          active: active,
          order: order,
          includeNetWorth: includeNetWorth,
          accountRole: accountRole,
          creditCardType: creditCardType,
          monthlyPaymentDate: monthlyPaymentDate,
          liabilityType: liabilityType,
          liabilityDirection: liabilityDirection,
          interest: interest,
          interestPeriod: interestPeriod,
          notes: notes,
          latitude: latitude,
          longitude: longitude,
          zoomLevel: zoomLevel,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
