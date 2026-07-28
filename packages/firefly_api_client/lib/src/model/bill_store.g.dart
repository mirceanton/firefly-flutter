// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bill_store.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$BillStore extends BillStore {
  @override
  final String? currencyId;
  @override
  final String? currencyCode;
  @override
  final String name;
  @override
  final String amountMin;
  @override
  final String amountMax;
  @override
  final DateTime date;
  @override
  final DateTime? endDate;
  @override
  final DateTime? extensionDate;
  @override
  final BillRepeatFrequency repeatFreq;
  @override
  final int? skip;
  @override
  final bool? active;
  @override
  final String? notes;
  @override
  final String? objectGroupId;
  @override
  final String? objectGroupTitle;

  factory _$BillStore([void Function(BillStoreBuilder)? updates]) =>
      (BillStoreBuilder()..update(updates))._build();

  _$BillStore._(
      {this.currencyId,
      this.currencyCode,
      required this.name,
      required this.amountMin,
      required this.amountMax,
      required this.date,
      this.endDate,
      this.extensionDate,
      required this.repeatFreq,
      this.skip,
      this.active,
      this.notes,
      this.objectGroupId,
      this.objectGroupTitle})
      : super._();
  @override
  BillStore rebuild(void Function(BillStoreBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  BillStoreBuilder toBuilder() => BillStoreBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is BillStore &&
        currencyId == other.currencyId &&
        currencyCode == other.currencyCode &&
        name == other.name &&
        amountMin == other.amountMin &&
        amountMax == other.amountMax &&
        date == other.date &&
        endDate == other.endDate &&
        extensionDate == other.extensionDate &&
        repeatFreq == other.repeatFreq &&
        skip == other.skip &&
        active == other.active &&
        notes == other.notes &&
        objectGroupId == other.objectGroupId &&
        objectGroupTitle == other.objectGroupTitle;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, currencyId.hashCode);
    _$hash = $jc(_$hash, currencyCode.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, amountMin.hashCode);
    _$hash = $jc(_$hash, amountMax.hashCode);
    _$hash = $jc(_$hash, date.hashCode);
    _$hash = $jc(_$hash, endDate.hashCode);
    _$hash = $jc(_$hash, extensionDate.hashCode);
    _$hash = $jc(_$hash, repeatFreq.hashCode);
    _$hash = $jc(_$hash, skip.hashCode);
    _$hash = $jc(_$hash, active.hashCode);
    _$hash = $jc(_$hash, notes.hashCode);
    _$hash = $jc(_$hash, objectGroupId.hashCode);
    _$hash = $jc(_$hash, objectGroupTitle.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'BillStore')
          ..add('currencyId', currencyId)
          ..add('currencyCode', currencyCode)
          ..add('name', name)
          ..add('amountMin', amountMin)
          ..add('amountMax', amountMax)
          ..add('date', date)
          ..add('endDate', endDate)
          ..add('extensionDate', extensionDate)
          ..add('repeatFreq', repeatFreq)
          ..add('skip', skip)
          ..add('active', active)
          ..add('notes', notes)
          ..add('objectGroupId', objectGroupId)
          ..add('objectGroupTitle', objectGroupTitle))
        .toString();
  }
}

class BillStoreBuilder implements Builder<BillStore, BillStoreBuilder> {
  _$BillStore? _$v;

  String? _currencyId;
  String? get currencyId => _$this._currencyId;
  set currencyId(String? currencyId) => _$this._currencyId = currencyId;

  String? _currencyCode;
  String? get currencyCode => _$this._currencyCode;
  set currencyCode(String? currencyCode) => _$this._currencyCode = currencyCode;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  String? _amountMin;
  String? get amountMin => _$this._amountMin;
  set amountMin(String? amountMin) => _$this._amountMin = amountMin;

  String? _amountMax;
  String? get amountMax => _$this._amountMax;
  set amountMax(String? amountMax) => _$this._amountMax = amountMax;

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

  BillStoreBuilder() {
    BillStore._defaults(this);
  }

  BillStoreBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _currencyId = $v.currencyId;
      _currencyCode = $v.currencyCode;
      _name = $v.name;
      _amountMin = $v.amountMin;
      _amountMax = $v.amountMax;
      _date = $v.date;
      _endDate = $v.endDate;
      _extensionDate = $v.extensionDate;
      _repeatFreq = $v.repeatFreq;
      _skip = $v.skip;
      _active = $v.active;
      _notes = $v.notes;
      _objectGroupId = $v.objectGroupId;
      _objectGroupTitle = $v.objectGroupTitle;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(BillStore other) {
    _$v = other as _$BillStore;
  }

  @override
  void update(void Function(BillStoreBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  BillStore build() => _build();

  _$BillStore _build() {
    final _$result = _$v ??
        _$BillStore._(
          currencyId: currencyId,
          currencyCode: currencyCode,
          name:
              BuiltValueNullFieldError.checkNotNull(name, r'BillStore', 'name'),
          amountMin: BuiltValueNullFieldError.checkNotNull(
              amountMin, r'BillStore', 'amountMin'),
          amountMax: BuiltValueNullFieldError.checkNotNull(
              amountMax, r'BillStore', 'amountMax'),
          date:
              BuiltValueNullFieldError.checkNotNull(date, r'BillStore', 'date'),
          endDate: endDate,
          extensionDate: extensionDate,
          repeatFreq: BuiltValueNullFieldError.checkNotNull(
              repeatFreq, r'BillStore', 'repeatFreq'),
          skip: skip,
          active: active,
          notes: notes,
          objectGroupId: objectGroupId,
          objectGroupTitle: objectGroupTitle,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
