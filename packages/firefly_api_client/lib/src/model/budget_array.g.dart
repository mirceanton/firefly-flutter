// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'budget_array.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$BudgetArray extends BudgetArray {
  @override
  final BuiltList<BudgetRead> data;
  @override
  final Meta meta;

  factory _$BudgetArray([void Function(BudgetArrayBuilder)? updates]) =>
      (BudgetArrayBuilder()..update(updates))._build();

  _$BudgetArray._({required this.data, required this.meta}) : super._();
  @override
  BudgetArray rebuild(void Function(BudgetArrayBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  BudgetArrayBuilder toBuilder() => BudgetArrayBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is BudgetArray && data == other.data && meta == other.meta;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, data.hashCode);
    _$hash = $jc(_$hash, meta.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'BudgetArray')
          ..add('data', data)
          ..add('meta', meta))
        .toString();
  }
}

class BudgetArrayBuilder implements Builder<BudgetArray, BudgetArrayBuilder> {
  _$BudgetArray? _$v;

  ListBuilder<BudgetRead>? _data;
  ListBuilder<BudgetRead> get data =>
      _$this._data ??= ListBuilder<BudgetRead>();
  set data(ListBuilder<BudgetRead>? data) => _$this._data = data;

  MetaBuilder? _meta;
  MetaBuilder get meta => _$this._meta ??= MetaBuilder();
  set meta(MetaBuilder? meta) => _$this._meta = meta;

  BudgetArrayBuilder() {
    BudgetArray._defaults(this);
  }

  BudgetArrayBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _data = $v.data.toBuilder();
      _meta = $v.meta.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(BudgetArray other) {
    _$v = other as _$BudgetArray;
  }

  @override
  void update(void Function(BudgetArrayBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  BudgetArray build() => _build();

  _$BudgetArray _build() {
    _$BudgetArray _$result;
    try {
      _$result = _$v ??
          _$BudgetArray._(
            data: data.build(),
            meta: meta.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'data';
        data.build();
        _$failedField = 'meta';
        meta.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'BudgetArray', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
