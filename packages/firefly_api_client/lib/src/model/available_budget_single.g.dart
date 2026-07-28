// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'available_budget_single.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$AvailableBudgetSingle extends AvailableBudgetSingle {
  @override
  final AvailableBudgetRead data;

  factory _$AvailableBudgetSingle(
          [void Function(AvailableBudgetSingleBuilder)? updates]) =>
      (AvailableBudgetSingleBuilder()..update(updates))._build();

  _$AvailableBudgetSingle._({required this.data}) : super._();
  @override
  AvailableBudgetSingle rebuild(
          void Function(AvailableBudgetSingleBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  AvailableBudgetSingleBuilder toBuilder() =>
      AvailableBudgetSingleBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is AvailableBudgetSingle && data == other.data;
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
    return (newBuiltValueToStringHelper(r'AvailableBudgetSingle')
          ..add('data', data))
        .toString();
  }
}

class AvailableBudgetSingleBuilder
    implements Builder<AvailableBudgetSingle, AvailableBudgetSingleBuilder> {
  _$AvailableBudgetSingle? _$v;

  AvailableBudgetReadBuilder? _data;
  AvailableBudgetReadBuilder get data =>
      _$this._data ??= AvailableBudgetReadBuilder();
  set data(AvailableBudgetReadBuilder? data) => _$this._data = data;

  AvailableBudgetSingleBuilder() {
    AvailableBudgetSingle._defaults(this);
  }

  AvailableBudgetSingleBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _data = $v.data.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(AvailableBudgetSingle other) {
    _$v = other as _$AvailableBudgetSingle;
  }

  @override
  void update(void Function(AvailableBudgetSingleBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  AvailableBudgetSingle build() => _build();

  _$AvailableBudgetSingle _build() {
    _$AvailableBudgetSingle _$result;
    try {
      _$result = _$v ??
          _$AvailableBudgetSingle._(
            data: data.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'data';
        data.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'AvailableBudgetSingle', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
