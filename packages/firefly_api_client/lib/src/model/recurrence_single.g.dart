// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'recurrence_single.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$RecurrenceSingle extends RecurrenceSingle {
  @override
  final RecurrenceRead data;

  factory _$RecurrenceSingle(
          [void Function(RecurrenceSingleBuilder)? updates]) =>
      (RecurrenceSingleBuilder()..update(updates))._build();

  _$RecurrenceSingle._({required this.data}) : super._();
  @override
  RecurrenceSingle rebuild(void Function(RecurrenceSingleBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  RecurrenceSingleBuilder toBuilder() =>
      RecurrenceSingleBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is RecurrenceSingle && data == other.data;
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
    return (newBuiltValueToStringHelper(r'RecurrenceSingle')..add('data', data))
        .toString();
  }
}

class RecurrenceSingleBuilder
    implements Builder<RecurrenceSingle, RecurrenceSingleBuilder> {
  _$RecurrenceSingle? _$v;

  RecurrenceReadBuilder? _data;
  RecurrenceReadBuilder get data => _$this._data ??= RecurrenceReadBuilder();
  set data(RecurrenceReadBuilder? data) => _$this._data = data;

  RecurrenceSingleBuilder() {
    RecurrenceSingle._defaults(this);
  }

  RecurrenceSingleBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _data = $v.data.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(RecurrenceSingle other) {
    _$v = other as _$RecurrenceSingle;
  }

  @override
  void update(void Function(RecurrenceSingleBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  RecurrenceSingle build() => _build();

  _$RecurrenceSingle _build() {
    _$RecurrenceSingle _$result;
    try {
      _$result = _$v ??
          _$RecurrenceSingle._(
            data: data.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'data';
        data.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'RecurrenceSingle', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
