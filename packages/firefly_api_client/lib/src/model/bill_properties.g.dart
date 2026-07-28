// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bill_properties.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$BillProperties extends BillProperties {
  @override
  final DateTime? createdAt;
  @override
  final DateTime? updatedAt;
  @override
  final String? name;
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
  final String? amountMin;
  @override
  final String? pcAmountMin;
  @override
  final String? amountMax;
  @override
  final String? pcAmountMax;
  @override
  final String? amountAvg;
  @override
  final String? pcAmountAvg;
  @override
  final DateTime? date;
  @override
  final DateTime? endDate;
  @override
  final DateTime? extensionDate;
  @override
  final BillRepeatFrequency? repeatFreq;
  @override
  final int? skip;
  @override
  final bool? active;
  @override
  final int? order;
  @override
  final String? notes;
  @override
  final String? objectGroupId;
  @override
  final int? objectGroupOrder;
  @override
  final String? objectGroupTitle;
  @override
  final BuiltList<BillPropertiesPaidDatesInner>? paidDates;
  @override
  final BuiltList<DateTime>? payDates;
  @override
  final DateTime? nextExpectedMatch;
  @override
  final String? nextExpectedMatchDiff;

  factory _$BillProperties([void Function(BillPropertiesBuilder)? updates]) =>
      (BillPropertiesBuilder()..update(updates))._build();

  _$BillProperties._(
      {this.createdAt,
      this.updatedAt,
      this.name,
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
      this.amountMin,
      this.pcAmountMin,
      this.amountMax,
      this.pcAmountMax,
      this.amountAvg,
      this.pcAmountAvg,
      this.date,
      this.endDate,
      this.extensionDate,
      this.repeatFreq,
      this.skip,
      this.active,
      this.order,
      this.notes,
      this.objectGroupId,
      this.objectGroupOrder,
      this.objectGroupTitle,
      this.paidDates,
      this.payDates,
      this.nextExpectedMatch,
      this.nextExpectedMatchDiff})
      : super._();
  @override
  BillProperties rebuild(void Function(BillPropertiesBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  BillPropertiesBuilder toBuilder() => BillPropertiesBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is BillProperties &&
        createdAt == other.createdAt &&
        updatedAt == other.updatedAt &&
        name == other.name &&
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
        amountMin == other.amountMin &&
        pcAmountMin == other.pcAmountMin &&
        amountMax == other.amountMax &&
        pcAmountMax == other.pcAmountMax &&
        amountAvg == other.amountAvg &&
        pcAmountAvg == other.pcAmountAvg &&
        date == other.date &&
        endDate == other.endDate &&
        extensionDate == other.extensionDate &&
        repeatFreq == other.repeatFreq &&
        skip == other.skip &&
        active == other.active &&
        order == other.order &&
        notes == other.notes &&
        objectGroupId == other.objectGroupId &&
        objectGroupOrder == other.objectGroupOrder &&
        objectGroupTitle == other.objectGroupTitle &&
        paidDates == other.paidDates &&
        payDates == other.payDates &&
        nextExpectedMatch == other.nextExpectedMatch &&
        nextExpectedMatchDiff == other.nextExpectedMatchDiff;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, createdAt.hashCode);
    _$hash = $jc(_$hash, updatedAt.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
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
    _$hash = $jc(_$hash, amountMin.hashCode);
    _$hash = $jc(_$hash, pcAmountMin.hashCode);
    _$hash = $jc(_$hash, amountMax.hashCode);
    _$hash = $jc(_$hash, pcAmountMax.hashCode);
    _$hash = $jc(_$hash, amountAvg.hashCode);
    _$hash = $jc(_$hash, pcAmountAvg.hashCode);
    _$hash = $jc(_$hash, date.hashCode);
    _$hash = $jc(_$hash, endDate.hashCode);
    _$hash = $jc(_$hash, extensionDate.hashCode);
    _$hash = $jc(_$hash, repeatFreq.hashCode);
    _$hash = $jc(_$hash, skip.hashCode);
    _$hash = $jc(_$hash, active.hashCode);
    _$hash = $jc(_$hash, order.hashCode);
    _$hash = $jc(_$hash, notes.hashCode);
    _$hash = $jc(_$hash, objectGroupId.hashCode);
    _$hash = $jc(_$hash, objectGroupOrder.hashCode);
    _$hash = $jc(_$hash, objectGroupTitle.hashCode);
    _$hash = $jc(_$hash, paidDates.hashCode);
    _$hash = $jc(_$hash, payDates.hashCode);
    _$hash = $jc(_$hash, nextExpectedMatch.hashCode);
    _$hash = $jc(_$hash, nextExpectedMatchDiff.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'BillProperties')
          ..add('createdAt', createdAt)
          ..add('updatedAt', updatedAt)
          ..add('name', name)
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
          ..add('amountMin', amountMin)
          ..add('pcAmountMin', pcAmountMin)
          ..add('amountMax', amountMax)
          ..add('pcAmountMax', pcAmountMax)
          ..add('amountAvg', amountAvg)
          ..add('pcAmountAvg', pcAmountAvg)
          ..add('date', date)
          ..add('endDate', endDate)
          ..add('extensionDate', extensionDate)
          ..add('repeatFreq', repeatFreq)
          ..add('skip', skip)
          ..add('active', active)
          ..add('order', order)
          ..add('notes', notes)
          ..add('objectGroupId', objectGroupId)
          ..add('objectGroupOrder', objectGroupOrder)
          ..add('objectGroupTitle', objectGroupTitle)
          ..add('paidDates', paidDates)
          ..add('payDates', payDates)
          ..add('nextExpectedMatch', nextExpectedMatch)
          ..add('nextExpectedMatchDiff', nextExpectedMatchDiff))
        .toString();
  }
}

class BillPropertiesBuilder
    implements Builder<BillProperties, BillPropertiesBuilder> {
  _$BillProperties? _$v;

  DateTime? _createdAt;
  DateTime? get createdAt => _$this._createdAt;
  set createdAt(DateTime? createdAt) => _$this._createdAt = createdAt;

  DateTime? _updatedAt;
  DateTime? get updatedAt => _$this._updatedAt;
  set updatedAt(DateTime? updatedAt) => _$this._updatedAt = updatedAt;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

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

  String? _amountMin;
  String? get amountMin => _$this._amountMin;
  set amountMin(String? amountMin) => _$this._amountMin = amountMin;

  String? _pcAmountMin;
  String? get pcAmountMin => _$this._pcAmountMin;
  set pcAmountMin(String? pcAmountMin) => _$this._pcAmountMin = pcAmountMin;

  String? _amountMax;
  String? get amountMax => _$this._amountMax;
  set amountMax(String? amountMax) => _$this._amountMax = amountMax;

  String? _pcAmountMax;
  String? get pcAmountMax => _$this._pcAmountMax;
  set pcAmountMax(String? pcAmountMax) => _$this._pcAmountMax = pcAmountMax;

  String? _amountAvg;
  String? get amountAvg => _$this._amountAvg;
  set amountAvg(String? amountAvg) => _$this._amountAvg = amountAvg;

  String? _pcAmountAvg;
  String? get pcAmountAvg => _$this._pcAmountAvg;
  set pcAmountAvg(String? pcAmountAvg) => _$this._pcAmountAvg = pcAmountAvg;

  DateTime? _date;
  DateTime? get date => _$this._date;
  set date(DateTime? date) => _$this._date = date;

  DateTime? _endDate;
  DateTime? get endDate => _$this._endDate;
  set endDate(DateTime? endDate) => _$this._endDate = endDate;

  DateTime? _extensionDate;
  DateTime? get extensionDate => _$this._extensionDate;
  set extensionDate(DateTime? extensionDate) =>
      _$this._extensionDate = extensionDate;

  BillRepeatFrequency? _repeatFreq;
  BillRepeatFrequency? get repeatFreq => _$this._repeatFreq;
  set repeatFreq(BillRepeatFrequency? repeatFreq) =>
      _$this._repeatFreq = repeatFreq;

  int? _skip;
  int? get skip => _$this._skip;
  set skip(int? skip) => _$this._skip = skip;

  bool? _active;
  bool? get active => _$this._active;
  set active(bool? active) => _$this._active = active;

  int? _order;
  int? get order => _$this._order;
  set order(int? order) => _$this._order = order;

  String? _notes;
  String? get notes => _$this._notes;
  set notes(String? notes) => _$this._notes = notes;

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

  ListBuilder<BillPropertiesPaidDatesInner>? _paidDates;
  ListBuilder<BillPropertiesPaidDatesInner> get paidDates =>
      _$this._paidDates ??= ListBuilder<BillPropertiesPaidDatesInner>();
  set paidDates(ListBuilder<BillPropertiesPaidDatesInner>? paidDates) =>
      _$this._paidDates = paidDates;

  ListBuilder<DateTime>? _payDates;
  ListBuilder<DateTime> get payDates =>
      _$this._payDates ??= ListBuilder<DateTime>();
  set payDates(ListBuilder<DateTime>? payDates) => _$this._payDates = payDates;

  DateTime? _nextExpectedMatch;
  DateTime? get nextExpectedMatch => _$this._nextExpectedMatch;
  set nextExpectedMatch(DateTime? nextExpectedMatch) =>
      _$this._nextExpectedMatch = nextExpectedMatch;

  String? _nextExpectedMatchDiff;
  String? get nextExpectedMatchDiff => _$this._nextExpectedMatchDiff;
  set nextExpectedMatchDiff(String? nextExpectedMatchDiff) =>
      _$this._nextExpectedMatchDiff = nextExpectedMatchDiff;

  BillPropertiesBuilder() {
    BillProperties._defaults(this);
  }

  BillPropertiesBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _createdAt = $v.createdAt;
      _updatedAt = $v.updatedAt;
      _name = $v.name;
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
      _amountMin = $v.amountMin;
      _pcAmountMin = $v.pcAmountMin;
      _amountMax = $v.amountMax;
      _pcAmountMax = $v.pcAmountMax;
      _amountAvg = $v.amountAvg;
      _pcAmountAvg = $v.pcAmountAvg;
      _date = $v.date;
      _endDate = $v.endDate;
      _extensionDate = $v.extensionDate;
      _repeatFreq = $v.repeatFreq;
      _skip = $v.skip;
      _active = $v.active;
      _order = $v.order;
      _notes = $v.notes;
      _objectGroupId = $v.objectGroupId;
      _objectGroupOrder = $v.objectGroupOrder;
      _objectGroupTitle = $v.objectGroupTitle;
      _paidDates = $v.paidDates?.toBuilder();
      _payDates = $v.payDates?.toBuilder();
      _nextExpectedMatch = $v.nextExpectedMatch;
      _nextExpectedMatchDiff = $v.nextExpectedMatchDiff;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(BillProperties other) {
    _$v = other as _$BillProperties;
  }

  @override
  void update(void Function(BillPropertiesBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  BillProperties build() => _build();

  _$BillProperties _build() {
    _$BillProperties _$result;
    try {
      _$result = _$v ??
          _$BillProperties._(
            createdAt: createdAt,
            updatedAt: updatedAt,
            name: name,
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
            amountMin: amountMin,
            pcAmountMin: pcAmountMin,
            amountMax: amountMax,
            pcAmountMax: pcAmountMax,
            amountAvg: amountAvg,
            pcAmountAvg: pcAmountAvg,
            date: date,
            endDate: endDate,
            extensionDate: extensionDate,
            repeatFreq: repeatFreq,
            skip: skip,
            active: active,
            order: order,
            notes: notes,
            objectGroupId: objectGroupId,
            objectGroupOrder: objectGroupOrder,
            objectGroupTitle: objectGroupTitle,
            paidDates: _paidDates?.build(),
            payDates: _payDates?.build(),
            nextExpectedMatch: nextExpectedMatch,
            nextExpectedMatchDiff: nextExpectedMatchDiff,
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'paidDates';
        _paidDates?.build();
        _$failedField = 'payDates';
        _payDates?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'BillProperties', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
