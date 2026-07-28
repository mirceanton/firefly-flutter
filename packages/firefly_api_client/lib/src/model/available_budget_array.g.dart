// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'available_budget_array.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$AvailableBudgetArray extends AvailableBudgetArray {
  @override
  final BuiltList<AvailableBudgetRead> data;
  @override
  final Meta meta;

  factory _$AvailableBudgetArray(
          [void Function(AvailableBudgetArrayBuilder)? updates]) =>
      (AvailableBudgetArrayBuilder()..update(updates))._build();

  _$AvailableBudgetArray._({required this.data, required this.meta})
      : super._();
  @override
  AvailableBudgetArray rebuild(
          void Function(AvailableBudgetArrayBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  AvailableBudgetArrayBuilder toBuilder() =>
      AvailableBudgetArrayBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is AvailableBudgetArray &&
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
    return (newBuiltValueToStringHelper(r'AvailableBudgetArray')
          ..add('data', data)
          ..add('meta', meta))
        .toString();
  }
}

class AvailableBudgetArrayBuilder
    implements Builder<AvailableBudgetArray, AvailableBudgetArrayBuilder> {
  _$AvailableBudgetArray? _$v;

  ListBuilder<AvailableBudgetRead>? _data;
  ListBuilder<AvailableBudgetRead> get data =>
      _$this._data ??= ListBuilder<AvailableBudgetRead>();
  set data(ListBuilder<AvailableBudgetRead>? data) => _$this._data = data;

  MetaBuilder? _meta;
  MetaBuilder get meta => _$this._meta ??= MetaBuilder();
  set meta(MetaBuilder? meta) => _$this._meta = meta;

  AvailableBudgetArrayBuilder() {
    AvailableBudgetArray._defaults(this);
  }

  AvailableBudgetArrayBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _data = $v.data.toBuilder();
      _meta = $v.meta.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(AvailableBudgetArray other) {
    _$v = other as _$AvailableBudgetArray;
  }

  @override
  void update(void Function(AvailableBudgetArrayBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  AvailableBudgetArray build() => _build();

  _$AvailableBudgetArray _build() {
    _$AvailableBudgetArray _$result;
    try {
      _$result = _$v ??
          _$AvailableBudgetArray._(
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
            r'AvailableBudgetArray', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
