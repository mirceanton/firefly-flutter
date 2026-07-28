// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'budget_single.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$BudgetSingle extends BudgetSingle {
  @override
  final BudgetRead data;

  factory _$BudgetSingle([void Function(BudgetSingleBuilder)? updates]) =>
      (BudgetSingleBuilder()..update(updates))._build();

  _$BudgetSingle._({required this.data}) : super._();
  @override
  BudgetSingle rebuild(void Function(BudgetSingleBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  BudgetSingleBuilder toBuilder() => BudgetSingleBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is BudgetSingle && data == other.data;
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
    return (newBuiltValueToStringHelper(r'BudgetSingle')..add('data', data))
        .toString();
  }
}

class BudgetSingleBuilder
    implements Builder<BudgetSingle, BudgetSingleBuilder> {
  _$BudgetSingle? _$v;

  BudgetReadBuilder? _data;
  BudgetReadBuilder get data => _$this._data ??= BudgetReadBuilder();
  set data(BudgetReadBuilder? data) => _$this._data = data;

  BudgetSingleBuilder() {
    BudgetSingle._defaults(this);
  }

  BudgetSingleBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _data = $v.data.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(BudgetSingle other) {
    _$v = other as _$BudgetSingle;
  }

  @override
  void update(void Function(BudgetSingleBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  BudgetSingle build() => _build();

  _$BudgetSingle _build() {
    _$BudgetSingle _$result;
    try {
      _$result = _$v ??
          _$BudgetSingle._(
            data: data.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'data';
        data.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'BudgetSingle', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
