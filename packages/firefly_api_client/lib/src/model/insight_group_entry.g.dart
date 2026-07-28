// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'insight_group_entry.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$InsightGroupEntry extends InsightGroupEntry {
  @override
  final String? id;
  @override
  final String? name;
  @override
  final String? difference;
  @override
  final double? differenceFloat;
  @override
  final String? currencyId;
  @override
  final String? currencyCode;

  factory _$InsightGroupEntry(
          [void Function(InsightGroupEntryBuilder)? updates]) =>
      (InsightGroupEntryBuilder()..update(updates))._build();

  _$InsightGroupEntry._(
      {this.id,
      this.name,
      this.difference,
      this.differenceFloat,
      this.currencyId,
      this.currencyCode})
      : super._();
  @override
  InsightGroupEntry rebuild(void Function(InsightGroupEntryBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  InsightGroupEntryBuilder toBuilder() =>
      InsightGroupEntryBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is InsightGroupEntry &&
        id == other.id &&
        name == other.name &&
        difference == other.difference &&
        differenceFloat == other.differenceFloat &&
        currencyId == other.currencyId &&
        currencyCode == other.currencyCode;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, difference.hashCode);
    _$hash = $jc(_$hash, differenceFloat.hashCode);
    _$hash = $jc(_$hash, currencyId.hashCode);
    _$hash = $jc(_$hash, currencyCode.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'InsightGroupEntry')
          ..add('id', id)
          ..add('name', name)
          ..add('difference', difference)
          ..add('differenceFloat', differenceFloat)
          ..add('currencyId', currencyId)
          ..add('currencyCode', currencyCode))
        .toString();
  }
}

class InsightGroupEntryBuilder
    implements Builder<InsightGroupEntry, InsightGroupEntryBuilder> {
  _$InsightGroupEntry? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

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

  InsightGroupEntryBuilder() {
    InsightGroupEntry._defaults(this);
  }

  InsightGroupEntryBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _name = $v.name;
      _difference = $v.difference;
      _differenceFloat = $v.differenceFloat;
      _currencyId = $v.currencyId;
      _currencyCode = $v.currencyCode;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(InsightGroupEntry other) {
    _$v = other as _$InsightGroupEntry;
  }

  @override
  void update(void Function(InsightGroupEntryBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  InsightGroupEntry build() => _build();

  _$InsightGroupEntry _build() {
    final _$result = _$v ??
        _$InsightGroupEntry._(
          id: id,
          name: name,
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
