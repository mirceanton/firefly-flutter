// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'object_group_single.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ObjectGroupSingle extends ObjectGroupSingle {
  @override
  final ObjectGroupRead data;

  factory _$ObjectGroupSingle(
          [void Function(ObjectGroupSingleBuilder)? updates]) =>
      (ObjectGroupSingleBuilder()..update(updates))._build();

  _$ObjectGroupSingle._({required this.data}) : super._();
  @override
  ObjectGroupSingle rebuild(void Function(ObjectGroupSingleBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ObjectGroupSingleBuilder toBuilder() =>
      ObjectGroupSingleBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ObjectGroupSingle && data == other.data;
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
    return (newBuiltValueToStringHelper(r'ObjectGroupSingle')
          ..add('data', data))
        .toString();
  }
}

class ObjectGroupSingleBuilder
    implements Builder<ObjectGroupSingle, ObjectGroupSingleBuilder> {
  _$ObjectGroupSingle? _$v;

  ObjectGroupReadBuilder? _data;
  ObjectGroupReadBuilder get data => _$this._data ??= ObjectGroupReadBuilder();
  set data(ObjectGroupReadBuilder? data) => _$this._data = data;

  ObjectGroupSingleBuilder() {
    ObjectGroupSingle._defaults(this);
  }

  ObjectGroupSingleBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _data = $v.data.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ObjectGroupSingle other) {
    _$v = other as _$ObjectGroupSingle;
  }

  @override
  void update(void Function(ObjectGroupSingleBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ObjectGroupSingle build() => _build();

  _$ObjectGroupSingle _build() {
    _$ObjectGroupSingle _$result;
    try {
      _$result = _$v ??
          _$ObjectGroupSingle._(
            data: data.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'data';
        data.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'ObjectGroupSingle', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
