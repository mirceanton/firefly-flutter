// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'insight_transfer_entry.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$InsightTransferEntry extends InsightTransferEntry {
  @override
  final String? id;
  @override
  final String? name;
  @override
  final String? difference;
  @override
  final double? differenceFloat;
  @override
  final String? in_;
  @override
  final double? inFloat;
  @override
  final String? out_;
  @override
  final double? outFloat;
  @override
  final String? currencyId;
  @override
  final String? currencyCode;

  factory _$InsightTransferEntry(
          [void Function(InsightTransferEntryBuilder)? updates]) =>
      (InsightTransferEntryBuilder()..update(updates))._build();

  _$InsightTransferEntry._(
      {this.id,
      this.name,
      this.difference,
      this.differenceFloat,
      this.in_,
      this.inFloat,
      this.out_,
      this.outFloat,
      this.currencyId,
      this.currencyCode})
      : super._();
  @override
  InsightTransferEntry rebuild(
          void Function(InsightTransferEntryBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  InsightTransferEntryBuilder toBuilder() =>
      InsightTransferEntryBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is InsightTransferEntry &&
        id == other.id &&
        name == other.name &&
        difference == other.difference &&
        differenceFloat == other.differenceFloat &&
        in_ == other.in_ &&
        inFloat == other.inFloat &&
        out_ == other.out_ &&
        outFloat == other.outFloat &&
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
    _$hash = $jc(_$hash, in_.hashCode);
    _$hash = $jc(_$hash, inFloat.hashCode);
    _$hash = $jc(_$hash, out_.hashCode);
    _$hash = $jc(_$hash, outFloat.hashCode);
    _$hash = $jc(_$hash, currencyId.hashCode);
    _$hash = $jc(_$hash, currencyCode.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'InsightTransferEntry')
          ..add('id', id)
          ..add('name', name)
          ..add('difference', difference)
          ..add('differenceFloat', differenceFloat)
          ..add('in_', in_)
          ..add('inFloat', inFloat)
          ..add('out_', out_)
          ..add('outFloat', outFloat)
          ..add('currencyId', currencyId)
          ..add('currencyCode', currencyCode))
        .toString();
  }
}

class InsightTransferEntryBuilder
    implements Builder<InsightTransferEntry, InsightTransferEntryBuilder> {
  _$InsightTransferEntry? _$v;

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

  String? _in_;
  String? get in_ => _$this._in_;
  set in_(String? in_) => _$this._in_ = in_;

  double? _inFloat;
  double? get inFloat => _$this._inFloat;
  set inFloat(double? inFloat) => _$this._inFloat = inFloat;

  String? _out_;
  String? get out_ => _$this._out_;
  set out_(String? out_) => _$this._out_ = out_;

  double? _outFloat;
  double? get outFloat => _$this._outFloat;
  set outFloat(double? outFloat) => _$this._outFloat = outFloat;

  String? _currencyId;
  String? get currencyId => _$this._currencyId;
  set currencyId(String? currencyId) => _$this._currencyId = currencyId;

  String? _currencyCode;
  String? get currencyCode => _$this._currencyCode;
  set currencyCode(String? currencyCode) => _$this._currencyCode = currencyCode;

  InsightTransferEntryBuilder() {
    InsightTransferEntry._defaults(this);
  }

  InsightTransferEntryBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _name = $v.name;
      _difference = $v.difference;
      _differenceFloat = $v.differenceFloat;
      _in_ = $v.in_;
      _inFloat = $v.inFloat;
      _out_ = $v.out_;
      _outFloat = $v.outFloat;
      _currencyId = $v.currencyId;
      _currencyCode = $v.currencyCode;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(InsightTransferEntry other) {
    _$v = other as _$InsightTransferEntry;
  }

  @override
  void update(void Function(InsightTransferEntryBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  InsightTransferEntry build() => _build();

  _$InsightTransferEntry _build() {
    final _$result = _$v ??
        _$InsightTransferEntry._(
          id: id,
          name: name,
          difference: difference,
          differenceFloat: differenceFloat,
          in_: in_,
          inFloat: inFloat,
          out_: out_,
          outFloat: outFloat,
          currencyId: currencyId,
          currencyCode: currencyCode,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
