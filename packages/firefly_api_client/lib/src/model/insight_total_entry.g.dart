// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'insight_total_entry.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$InsightTotalEntry extends InsightTotalEntry {
  @override
  final String? difference;
  @override
  final double? differenceFloat;
  @override
  final String? currencyId;
  @override
  final String? currencyCode;

  factory _$InsightTotalEntry(
          [void Function(InsightTotalEntryBuilder)? updates]) =>
      (InsightTotalEntryBuilder()..update(updates))._build();

  _$InsightTotalEntry._(
      {this.difference,
      this.differenceFloat,
      this.currencyId,
      this.currencyCode})
      : super._();
  @override
  InsightTotalEntry rebuild(void Function(InsightTotalEntryBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  InsightTotalEntryBuilder toBuilder() =>
      InsightTotalEntryBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is InsightTotalEntry &&
        difference == other.difference &&
        differenceFloat == other.differenceFloat &&
        currencyId == other.currencyId &&
        currencyCode == other.currencyCode;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, difference.hashCode);
    _$hash = $jc(_$hash, differenceFloat.hashCode);
    _$hash = $jc(_$hash, currencyId.hashCode);
    _$hash = $jc(_$hash, currencyCode.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'InsightTotalEntry')
          ..add('difference', difference)
          ..add('differenceFloat', differenceFloat)
          ..add('currencyId', currencyId)
          ..add('currencyCode', currencyCode))
        .toString();
  }
}

class InsightTotalEntryBuilder
    implements Builder<InsightTotalEntry, InsightTotalEntryBuilder> {
  _$InsightTotalEntry? _$v;

  String? _difference;
  String? get difference => _$this._difference;
  set difference(String? difference) => _$this._difference = difference;

  double? _differenceFloat;
  double? get differenceFloat => _$this._differenceFloat;
  set differenceFloat(double? differenceFloat) =>
      _$this._differenceFloat = differenceFloat;

  String? _currencyId;
  String? get currencyId => _$this._currencyId;
  set currencyId(String? currencyId) => _$this._currencyId = currencyId;

  String? _currencyCode;
  String? get currencyCode => _$this._currencyCode;
  set currencyCode(String? currencyCode) => _$this._currencyCode = currencyCode;

  InsightTotalEntryBuilder() {
    InsightTotalEntry._defaults(this);
  }

  InsightTotalEntryBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _difference = $v.difference;
      _differenceFloat = $v.differenceFloat;
      _currencyId = $v.currencyId;
      _currencyCode = $v.currencyCode;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(InsightTotalEntry other) {
    _$v = other as _$InsightTotalEntry;
  }

  @override
  void update(void Function(InsightTotalEntryBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  InsightTotalEntry build() => _build();

  _$InsightTotalEntry _build() {
    final _$result = _$v ??
        _$InsightTotalEntry._(
          difference: difference,
          differenceFloat: differenceFloat,
          currencyId: currencyId,
          currencyCode: currencyCode,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
