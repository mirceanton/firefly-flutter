// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transaction_link_single.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$TransactionLinkSingle extends TransactionLinkSingle {
  @override
  final TransactionLinkRead data;

  factory _$TransactionLinkSingle(
          [void Function(TransactionLinkSingleBuilder)? updates]) =>
      (TransactionLinkSingleBuilder()..update(updates))._build();

  _$TransactionLinkSingle._({required this.data}) : super._();
  @override
  TransactionLinkSingle rebuild(
          void Function(TransactionLinkSingleBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  TransactionLinkSingleBuilder toBuilder() =>
      TransactionLinkSingleBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is TransactionLinkSingle && data == other.data;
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
    return (newBuiltValueToStringHelper(r'TransactionLinkSingle')
          ..add('data', data))
        .toString();
  }
}

class TransactionLinkSingleBuilder
    implements Builder<TransactionLinkSingle, TransactionLinkSingleBuilder> {
  _$TransactionLinkSingle? _$v;

  TransactionLinkReadBuilder? _data;
  TransactionLinkReadBuilder get data =>
      _$this._data ??= TransactionLinkReadBuilder();
  set data(TransactionLinkReadBuilder? data) => _$this._data = data;

  TransactionLinkSingleBuilder() {
    TransactionLinkSingle._defaults(this);
  }

  TransactionLinkSingleBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _data = $v.data.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(TransactionLinkSingle other) {
    _$v = other as _$TransactionLinkSingle;
  }

  @override
  void update(void Function(TransactionLinkSingleBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  TransactionLinkSingle build() => _build();

  _$TransactionLinkSingle _build() {
    _$TransactionLinkSingle _$result;
    try {
      _$result = _$v ??
          _$TransactionLinkSingle._(
            data: data.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'data';
        data.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'TransactionLinkSingle', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
