// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bill_single.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$BillSingle extends BillSingle {
  @override
  final BillRead data;

  factory _$BillSingle([void Function(BillSingleBuilder)? updates]) =>
      (BillSingleBuilder()..update(updates))._build();

  _$BillSingle._({required this.data}) : super._();
  @override
  BillSingle rebuild(void Function(BillSingleBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  BillSingleBuilder toBuilder() => BillSingleBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is BillSingle && data == other.data;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, data.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'BillSingle')..add('data', data))
        .toString();
  }
}

class BillSingleBuilder implements Builder<BillSingle, BillSingleBuilder> {
  _$BillSingle? _$v;

  BillReadBuilder? _data;
  BillReadBuilder get data => _$this._data ??= BillReadBuilder();
  set data(BillReadBuilder? data) => _$this._data = data;

  BillSingleBuilder() {
    BillSingle._defaults(this);
  }

  BillSingleBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _data = $v.data.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(BillSingle other) {
    _$v = other as _$BillSingle;
  }

  @override
  void update(void Function(BillSingleBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  BillSingle build() => _build();

  _$BillSingle _build() {
    _$BillSingle _$result;
    try {
      _$result = _$v ??
          _$BillSingle._(
            data: data.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'data';
        data.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'BillSingle', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
