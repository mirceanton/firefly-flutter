// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'chart_data_set.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ChartDataSet extends ChartDataSet {
  @override
  final String? label;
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
  final DateTime? date;
  @override
  final DateTime? startDate;
  @override
  final DateTime? endDate;
  @override
  final String? type;
  @override
  final ChartDatasetPeriodProperty? period;
  @override
  final int? yAxisID;
  @override
  final BuiltList<ChartDataPoint>? entries;
  @override
  final BuiltList<ChartDataPoint>? pcEntries;

  factory _$ChartDataSet([void Function(ChartDataSetBuilder)? updates]) =>
      (ChartDataSetBuilder()..update(updates))._build();

  _$ChartDataSet._(
      {this.label,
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
      this.date,
      this.startDate,
      this.endDate,
      this.type,
      this.period,
      this.yAxisID,
      this.entries,
      this.pcEntries})
      : super._();
  @override
  ChartDataSet rebuild(void Function(ChartDataSetBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ChartDataSetBuilder toBuilder() => ChartDataSetBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ChartDataSet &&
        label == other.label &&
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
        date == other.date &&
        startDate == other.startDate &&
        endDate == other.endDate &&
        type == other.type &&
        period == other.period &&
        yAxisID == other.yAxisID &&
        entries == other.entries &&
        pcEntries == other.pcEntries;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, label.hashCode);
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
    _$hash = $jc(_$hash, date.hashCode);
    _$hash = $jc(_$hash, startDate.hashCode);
    _$hash = $jc(_$hash, endDate.hashCode);
    _$hash = $jc(_$hash, type.hashCode);
    _$hash = $jc(_$hash, period.hashCode);
    _$hash = $jc(_$hash, yAxisID.hashCode);
    _$hash = $jc(_$hash, entries.hashCode);
    _$hash = $jc(_$hash, pcEntries.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ChartDataSet')
          ..add('label', label)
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
          ..add('date', date)
          ..add('startDate', startDate)
          ..add('endDate', endDate)
          ..add('type', type)
          ..add('period', period)
          ..add('yAxisID', yAxisID)
          ..add('entries', entries)
          ..add('pcEntries', pcEntries))
        .toString();
  }
}

class ChartDataSetBuilder
    implements Builder<ChartDataSet, ChartDataSetBuilder> {
  _$ChartDataSet? _$v;

  String? _label;
  String? get label => _$this._label;
  set label(String? label) => _$this._label = label;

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

  DateTime? _date;
  DateTime? get date => _$this._date;
  set date(DateTime? date) => _$this._date = date;

  DateTime? _startDate;
  DateTime? get startDate => _$this._startDate;
  set startDate(DateTime? startDate) => _$this._startDate = startDate;

  DateTime? _endDate;
  DateTime? get endDate => _$this._endDate;
  set endDate(DateTime? endDate) => _$this._endDate = endDate;

  String? _type;
  String? get type => _$this._type;
  set type(String? type) => _$this._type = type;

  ChartDatasetPeriodProperty? _period;
  ChartDatasetPeriodProperty? get period => _$this._period;
  set period(ChartDatasetPeriodProperty? period) => _$this._period = period;

  int? _yAxisID;
  int? get yAxisID => _$this._yAxisID;
  set yAxisID(int? yAxisID) => _$this._yAxisID = yAxisID;

  ListBuilder<ChartDataPoint>? _entries;
  ListBuilder<ChartDataPoint> get entries =>
      _$this._entries ??= ListBuilder<ChartDataPoint>();
  set entries(ListBuilder<ChartDataPoint>? entries) =>
      _$this._entries = entries;

  ListBuilder<ChartDataPoint>? _pcEntries;
  ListBuilder<ChartDataPoint> get pcEntries =>
      _$this._pcEntries ??= ListBuilder<ChartDataPoint>();
  set pcEntries(ListBuilder<ChartDataPoint>? pcEntries) =>
      _$this._pcEntries = pcEntries;

  ChartDataSetBuilder() {
    ChartDataSet._defaults(this);
  }

  ChartDataSetBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _label = $v.label;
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
      _date = $v.date;
      _startDate = $v.startDate;
      _endDate = $v.endDate;
      _type = $v.type;
      _period = $v.period;
      _yAxisID = $v.yAxisID;
      _entries = $v.entries?.toBuilder();
      _pcEntries = $v.pcEntries?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ChartDataSet other) {
    _$v = other as _$ChartDataSet;
  }

  @override
  void update(void Function(ChartDataSetBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ChartDataSet build() => _build();

  _$ChartDataSet _build() {
    _$ChartDataSet _$result;
    try {
      _$result = _$v ??
          _$ChartDataSet._(
            label: label,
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
            date: date,
            startDate: startDate,
            endDate: endDate,
            type: type,
            period: period,
            yAxisID: yAxisID,
            entries: _entries?.build(),
            pcEntries: _pcEntries?.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'entries';
        _entries?.build();
        _$failedField = 'pcEntries';
        _pcEntries?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'ChartDataSet', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
