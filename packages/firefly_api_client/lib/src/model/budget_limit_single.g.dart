// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'budget_limit_single.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$BudgetLimitSingle extends BudgetLimitSingle {
  @override
  final BudgetLimitRead data;

  factory _$BudgetLimitSingle(
          [void Function(BudgetLimitSingleBuilder)? updates]) =>
      (BudgetLimitSingleBuilder()..update(updates))._build();

  _$BudgetLimitSingle._({required this.data}) : super._();
  @override
  BudgetLimitSingle rebuild(void Function(BudgetLimitSingleBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  BudgetLimitSingleBuilder toBuilder() =>
      BudgetLimitSingleBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is BudgetLimitSingle && data == other.data;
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
    return (newBuiltValueToStringHelper(r'BudgetLimitSingle')
          ..add('data', data))
        .toString();
  }
}

class BudgetLimitSingleBuilder
    implements Builder<BudgetLimitSingle, BudgetLimitSingleBuilder> {
  _$BudgetLimitSingle? _$v;

  BudgetLimitReadBuilder? _data;
  BudgetLimitReadBuilder get data => _$this._data ??= BudgetLimitReadBuilder();
  set data(BudgetLimitReadBuilder? data) => _$this._data = data;

  BudgetLimitSingleBuilder() {
    BudgetLimitSingle._defaults(this);
  }

  BudgetLimitSingleBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _data = $v.data.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(BudgetLimitSingle other) {
    _$v = other as _$BudgetLimitSingle;
  }

  @override
  void update(void Function(BudgetLimitSingleBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  BudgetLimitSingle build() => _build();

  _$BudgetLimitSingle _build() {
    _$BudgetLimitSingle _$result;
    try {
      _$result = _$v ??
          _$BudgetLimitSingle._(
            data: data.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'data';
        data.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'BudgetLimitSingle', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
