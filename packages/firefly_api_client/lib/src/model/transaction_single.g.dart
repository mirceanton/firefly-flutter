// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transaction_single.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$TransactionSingle extends TransactionSingle {
  @override
  final TransactionRead data;

  factory _$TransactionSingle(
          [void Function(TransactionSingleBuilder)? updates]) =>
      (TransactionSingleBuilder()..update(updates))._build();

  _$TransactionSingle._({required this.data}) : super._();
  @override
  TransactionSingle rebuild(void Function(TransactionSingleBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  TransactionSingleBuilder toBuilder() =>
      TransactionSingleBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is TransactionSingle && data == other.data;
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
    return (newBuiltValueToStringHelper(r'TransactionSingle')
          ..add('data', data))
        .toString();
  }
}

class TransactionSingleBuilder
    implements Builder<TransactionSingle, TransactionSingleBuilder> {
  _$TransactionSingle? _$v;

  TransactionReadBuilder? _data;
  TransactionReadBuilder get data => _$this._data ??= TransactionReadBuilder();
  set data(TransactionReadBuilder? data) => _$this._data = data;

  TransactionSingleBuilder() {
    TransactionSingle._defaults(this);
  }

  TransactionSingleBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _data = $v.data.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(TransactionSingle other) {
    _$v = other as _$TransactionSingle;
  }

  @override
  void update(void Function(TransactionSingleBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  TransactionSingle build() => _build();

  _$TransactionSingle _build() {
    _$TransactionSingle _$result;
    try {
      _$result = _$v ??
          _$TransactionSingle._(
            data: data.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'data';
        data.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'TransactionSingle', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
