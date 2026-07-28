// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'basic_summary_entry.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$BasicSummaryEntry extends BasicSummaryEntry {
  @override
  final String? key;
  @override
  final String? title;
  @override
  final double? monetaryValue;
  @override
  final String? currencyId;
  @override
  final String? currencyCode;
  @override
  final String? currencySymbol;
  @override
  final int? currencyDecimalPlaces;
  @override
  final bool? noAvailableBudgets;
  @override
  final String? valueParsed;
  @override
  final String? localIcon;
  @override
  final String? subTitle;

  factory _$BasicSummaryEntry(
          [void Function(BasicSummaryEntryBuilder)? updates]) =>
      (BasicSummaryEntryBuilder()..update(updates))._build();

  _$BasicSummaryEntry._(
      {this.key,
      this.title,
      this.monetaryValue,
      this.currencyId,
      this.currencyCode,
      this.currencySymbol,
      this.currencyDecimalPlaces,
      this.noAvailableBudgets,
      this.valueParsed,
      this.localIcon,
      this.subTitle})
      : super._();
  @override
  BasicSummaryEntry rebuild(void Function(BasicSummaryEntryBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  BasicSummaryEntryBuilder toBuilder() =>
      BasicSummaryEntryBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is BasicSummaryEntry &&
        key == other.key &&
        title == other.title &&
        monetaryValue == other.monetaryValue &&
        currencyId == other.currencyId &&
        currencyCode == other.currencyCode &&
        currencySymbol == other.currencySymbol &&
        currencyDecimalPlaces == other.currencyDecimalPlaces &&
        noAvailableBudgets == other.noAvailableBudgets &&
        valueParsed == other.valueParsed &&
        localIcon == other.localIcon &&
        subTitle == other.subTitle;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, key.hashCode);
    _$hash = $jc(_$hash, title.hashCode);
    _$hash = $jc(_$hash, monetaryValue.hashCode);
    _$hash = $jc(_$hash, currencyId.hashCode);
    _$hash = $jc(_$hash, currencyCode.hashCode);
    _$hash = $jc(_$hash, currencySymbol.hashCode);
    _$hash = $jc(_$hash, currencyDecimalPlaces.hashCode);
    _$hash = $jc(_$hash, noAvailableBudgets.hashCode);
    _$hash = $jc(_$hash, valueParsed.hashCode);
    _$hash = $jc(_$hash, localIcon.hashCode);
    _$hash = $jc(_$hash, subTitle.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'BasicSummaryEntry')
          ..add('key', key)
          ..add('title', title)
          ..add('monetaryValue', monetaryValue)
          ..add('currencyId', currencyId)
          ..add('currencyCode', currencyCode)
          ..add('currencySymbol', currencySymbol)
          ..add('currencyDecimalPlaces', currencyDecimalPlaces)
          ..add('noAvailableBudgets', noAvailableBudgets)
          ..add('valueParsed', valueParsed)
          ..add('localIcon', localIcon)
          ..add('subTitle', subTitle))
        .toString();
  }
}

class BasicSummaryEntryBuilder
    implements Builder<BasicSummaryEntry, BasicSummaryEntryBuilder> {
  _$BasicSummaryEntry? _$v;

  String? _key;
  String? get key => _$this._key;
  set key(String? key) => _$this._key = key;

  String? _title;
  String? get title => _$this._title;
  set title(String? title) => _$this._title = title;

  double? _monetaryValue;
  double? get monetaryValue => _$this._monetaryValue;
  set monetaryValue(double? monetaryValue) =>
      _$this._monetaryValue = monetaryValue;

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

  bool? _noAvailableBudgets;
  bool? get noAvailableBudgets => _$this._noAvailableBudgets;
  set noAvailableBudgets(bool? noAvailableBudgets) =>
      _$this._noAvailableBudgets = noAvailableBudgets;

  String? _valueParsed;
  String? get valueParsed => _$this._valueParsed;
  set valueParsed(String? valueParsed) => _$this._valueParsed = valueParsed;

  String? _localIcon;
  String? get localIcon => _$this._localIcon;
  set localIcon(String? localIcon) => _$this._localIcon = localIcon;

  String? _subTitle;
  String? get subTitle => _$this._subTitle;
  set subTitle(String? subTitle) => _$this._subTitle = subTitle;

  BasicSummaryEntryBuilder() {
    BasicSummaryEntry._defaults(this);
  }

  BasicSummaryEntryBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _key = $v.key;
      _title = $v.title;
      _monetaryValue = $v.monetaryValue;
      _currencyId = $v.currencyId;
      _currencyCode = $v.currencyCode;
      _currencySymbol = $v.currencySymbol;
      _currencyDecimalPlaces = $v.currencyDecimalPlaces;
      _noAvailableBudgets = $v.noAvailableBudgets;
      _valueParsed = $v.valueParsed;
      _localIcon = $v.localIcon;
      _subTitle = $v.subTitle;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(BasicSummaryEntry other) {
    _$v = other as _$BasicSummaryEntry;
  }

  @override
  void update(void Function(BasicSummaryEntryBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  BasicSummaryEntry build() => _build();

  _$BasicSummaryEntry _build() {
    final _$result = _$v ??
        _$BasicSummaryEntry._(
          key: key,
          title: title,
          monetaryValue: monetaryValue,
          currencyId: currencyId,
          currencyCode: currencyCode,
          currencySymbol: currencySymbol,
          currencyDecimalPlaces: currencyDecimalPlaces,
          noAvailableBudgets: noAvailableBudgets,
          valueParsed: valueParsed,
          localIcon: localIcon,
          subTitle: subTitle,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
