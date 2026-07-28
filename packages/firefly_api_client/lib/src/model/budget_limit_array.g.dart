// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'budget_limit_array.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$BudgetLimitArray extends BudgetLimitArray {
  @override
  final BuiltList<BudgetLimitRead> data;
  @override
  final Meta meta;

  factory _$BudgetLimitArray(
          [void Function(BudgetLimitArrayBuilder)? updates]) =>
      (BudgetLimitArrayBuilder()..update(updates))._build();

  _$BudgetLimitArray._({required this.data, required this.meta}) : super._();
  @override
  BudgetLimitArray rebuild(void Function(BudgetLimitArrayBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  BudgetLimitArrayBuilder toBuilder() =>
      BudgetLimitArrayBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is BudgetLimitArray &&
        data == other.data &&
        meta == other.meta;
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
    return (newBuiltValueToStringHelper(r'BudgetLimitArray')
          ..add('data', data)
          ..add('meta', meta))
        .toString();
  }
}

class BudgetLimitArrayBuilder
    implements Builder<BudgetLimitArray, BudgetLimitArrayBuilder> {
  _$BudgetLimitArray? _$v;

  ListBuilder<BudgetLimitRead>? _data;
  ListBuilder<BudgetLimitRead> get data =>
      _$this._data ??= ListBuilder<BudgetLimitRead>();
  set data(ListBuilder<BudgetLimitRead>? data) => _$this._data = data;

  MetaBuilder? _meta;
  MetaBuilder get meta => _$this._meta ??= MetaBuilder();
  set meta(MetaBuilder? meta) => _$this._meta = meta;

  BudgetLimitArrayBuilder() {
    BudgetLimitArray._defaults(this);
  }

  BudgetLimitArrayBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _data = $v.data.toBuilder();
      _meta = $v.meta.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(BudgetLimitArray other) {
    _$v = other as _$BudgetLimitArray;
  }

  @override
  void update(void Function(BudgetLimitArrayBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  BudgetLimitArray build() => _build();

  _$BudgetLimitArray _build() {
    _$BudgetLimitArray _$result;
    try {
      _$result = _$v ??
          _$BudgetLimitArray._(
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
            r'BudgetLimitArray', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
