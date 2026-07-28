// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'currency_exchange_properties.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$CurrencyExchangeProperties extends CurrencyExchangeProperties {
  @override
  final DateTime? createdAt;
  @override
  final DateTime? updatedAt;
  @override
  final String? fromCurrencyId;
  @override
  final String? fromCurrencyName;
  @override
  final String? fromCurrencyCode;
  @override
  final String? fromCurrencySymbol;
  @override
  final int? fromCurrencyDecimalPlaces;
  @override
  final String? toCurrencyId;
  @override
  final String? toCurrencyName;
  @override
  final String? toCurrencyCode;
  @override
  final String? toCurrencySymbol;
  @override
  final int? toCurrencyDecimalPlaces;
  @override
  final String? rate;
  @override
  final DateTime? date;

  factory _$CurrencyExchangeProperties(
          [void Function(CurrencyExchangePropertiesBuilder)? updates]) =>
      (CurrencyExchangePropertiesBuilder()..update(updates))._build();

  _$CurrencyExchangeProperties._(
      {this.createdAt,
      this.updatedAt,
      this.fromCurrencyId,
      this.fromCurrencyName,
      this.fromCurrencyCode,
      this.fromCurrencySymbol,
      this.fromCurrencyDecimalPlaces,
      this.toCurrencyId,
      this.toCurrencyName,
      this.toCurrencyCode,
      this.toCurrencySymbol,
      this.toCurrencyDecimalPlaces,
      this.rate,
      this.date})
      : super._();
  @override
  CurrencyExchangeProperties rebuild(
          void Function(CurrencyExchangePropertiesBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  CurrencyExchangePropertiesBuilder toBuilder() =>
      CurrencyExchangePropertiesBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is CurrencyExchangeProperties &&
        createdAt == other.createdAt &&
        updatedAt == other.updatedAt &&
        fromCurrencyId == other.fromCurrencyId &&
        fromCurrencyName == other.fromCurrencyName &&
        fromCurrencyCode == other.fromCurrencyCode &&
        fromCurrencySymbol == other.fromCurrencySymbol &&
        fromCurrencyDecimalPlaces == other.fromCurrencyDecimalPlaces &&
        toCurrencyId == other.toCurrencyId &&
        toCurrencyName == other.toCurrencyName &&
        toCurrencyCode == other.toCurrencyCode &&
        toCurrencySymbol == other.toCurrencySymbol &&
        toCurrencyDecimalPlaces == other.toCurrencyDecimalPlaces &&
        rate == other.rate &&
        date == other.date;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, createdAt.hashCode);
    _$hash = $jc(_$hash, updatedAt.hashCode);
    _$hash = $jc(_$hash, fromCurrencyId.hashCode);
    _$hash = $jc(_$hash, fromCurrencyName.hashCode);
    _$hash = $jc(_$hash, fromCurrencyCode.hashCode);
    _$hash = $jc(_$hash, fromCurrencySymbol.hashCode);
    _$hash = $jc(_$hash, fromCurrencyDecimalPlaces.hashCode);
    _$hash = $jc(_$hash, toCurrencyId.hashCode);
    _$hash = $jc(_$hash, toCurrencyName.hashCode);
    _$hash = $jc(_$hash, toCurrencyCode.hashCode);
    _$hash = $jc(_$hash, toCurrencySymbol.hashCode);
    _$hash = $jc(_$hash, toCurrencyDecimalPlaces.hashCode);
    _$hash = $jc(_$hash, rate.hashCode);
    _$hash = $jc(_$hash, date.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'CurrencyExchangeProperties')
          ..add('createdAt', createdAt)
          ..add('updatedAt', updatedAt)
          ..add('fromCurrencyId', fromCurrencyId)
          ..add('fromCurrencyName', fromCurrencyName)
          ..add('fromCurrencyCode', fromCurrencyCode)
          ..add('fromCurrencySymbol', fromCurrencySymbol)
          ..add('fromCurrencyDecimalPlaces', fromCurrencyDecimalPlaces)
          ..add('toCurrencyId', toCurrencyId)
          ..add('toCurrencyName', toCurrencyName)
          ..add('toCurrencyCode', toCurrencyCode)
          ..add('toCurrencySymbol', toCurrencySymbol)
          ..add('toCurrencyDecimalPlaces', toCurrencyDecimalPlaces)
          ..add('rate', rate)
          ..add('date', date))
        .toString();
  }
}

class CurrencyExchangePropertiesBuilder
    implements
        Builder<CurrencyExchangeProperties, CurrencyExchangePropertiesBuilder> {
  _$CurrencyExchangeProperties? _$v;

  DateTime? _createdAt;
  DateTime? get createdAt => _$this._createdAt;
  set createdAt(DateTime? createdAt) => _$this._createdAt = createdAt;

  DateTime? _updatedAt;
  DateTime? get updatedAt => _$this._updatedAt;
  set updatedAt(DateTime? updatedAt) => _$this._updatedAt = updatedAt;

  String? _fromCurrencyId;
  String? get fromCurrencyId => _$this._fromCurrencyId;
  set fromCurrencyId(String? fromCurrencyId) =>
      _$this._fromCurrencyId = fromCurrencyId;

  String? _fromCurrencyName;
  String? get fromCurrencyName => _$this._fromCurrencyName;
  set fromCurrencyName(String? fromCurrencyName) =>
      _$this._fromCurrencyName = fromCurrencyName;

  String? _fromCurrencyCode;
  String? get fromCurrencyCode => _$this._fromCurrencyCode;
  set fromCurrencyCode(String? fromCurrencyCode) =>
      _$this._fromCurrencyCode = fromCurrencyCode;

  String? _fromCurrencySymbol;
  String? get fromCurrencySymbol => _$this._fromCurrencySymbol;
  set fromCurrencySymbol(String? fromCurrencySymbol) =>
      _$this._fromCurrencySymbol = fromCurrencySymbol;

  int? _fromCurrencyDecimalPlaces;
  int? get fromCurrencyDecimalPlaces => _$this._fromCurrencyDecimalPlaces;
  set fromCurrencyDecimalPlaces(int? fromCurrencyDecimalPlaces) =>
      _$this._fromCurrencyDecimalPlaces = fromCurrencyDecimalPlaces;

  String? _toCurrencyId;
  String? get toCurrencyId => _$this._toCurrencyId;
  set toCurrencyId(String? toCurrencyId) => _$this._toCurrencyId = toCurrencyId;

  String? _toCurrencyName;
  String? get toCurrencyName => _$this._toCurrencyName;
  set toCurrencyName(String? toCurrencyName) =>
      _$this._toCurrencyName = toCurrencyName;

  String? _toCurrencyCode;
  String? get toCurrencyCode => _$this._toCurrencyCode;
  set toCurrencyCode(String? toCurrencyCode) =>
      _$this._toCurrencyCode = toCurrencyCode;

  String? _toCurrencySymbol;
  String? get toCurrencySymbol => _$this._toCurrencySymbol;
  set toCurrencySymbol(String? toCurrencySymbol) =>
      _$this._toCurrencySymbol = toCurrencySymbol;

  int? _toCurrencyDecimalPlaces;
  int? get toCurrencyDecimalPlaces => _$this._toCurrencyDecimalPlaces;
  set toCurrencyDecimalPlaces(int? toCurrencyDecimalPlaces) =>
      _$this._toCurrencyDecimalPlaces = toCurrencyDecimalPlaces;

  String? _rate;
  String? get rate => _$this._rate;
  set rate(String? rate) => _$this._rate = rate;

  DateTime? _date;
  DateTime? get date => _$this._date;
  set date(DateTime? date) => _$this._date = date;

  CurrencyExchangePropertiesBuilder() {
    CurrencyExchangeProperties._defaults(this);
  }

  CurrencyExchangePropertiesBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _createdAt = $v.createdAt;
      _updatedAt = $v.updatedAt;
      _fromCurrencyId = $v.fromCurrencyId;
      _fromCurrencyName = $v.fromCurrencyName;
      _fromCurrencyCode = $v.fromCurrencyCode;
      _fromCurrencySymbol = $v.fromCurrencySymbol;
      _fromCurrencyDecimalPlaces = $v.fromCurrencyDecimalPlaces;
      _toCurrencyId = $v.toCurrencyId;
      _toCurrencyName = $v.toCurrencyName;
      _toCurrencyCode = $v.toCurrencyCode;
      _toCurrencySymbol = $v.toCurrencySymbol;
      _toCurrencyDecimalPlaces = $v.toCurrencyDecimalPlaces;
      _rate = $v.rate;
      _date = $v.date;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(CurrencyExchangeProperties other) {
    _$v = other as _$CurrencyExchangeProperties;
  }

  @override
  void update(void Function(CurrencyExchangePropertiesBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  CurrencyExchangeProperties build() => _build();

  _$CurrencyExchangeProperties _build() {
    final _$result = _$v ??
        _$CurrencyExchangeProperties._(
          createdAt: createdAt,
          updatedAt: updatedAt,
          fromCurrencyId: fromCurrencyId,
          fromCurrencyName: fromCurrencyName,
          fromCurrencyCode: fromCurrencyCode,
          fromCurrencySymbol: fromCurrencySymbol,
          fromCurrencyDecimalPlaces: fromCurrencyDecimalPlaces,
          toCurrencyId: toCurrencyId,
          toCurrencyName: toCurrencyName,
          toCurrencyCode: toCurrencyCode,
          toCurrencySymbol: toCurrencySymbol,
          toCurrencyDecimalPlaces: toCurrencyDecimalPlaces,
          rate: rate,
          date: date,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
