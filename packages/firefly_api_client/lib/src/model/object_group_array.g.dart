// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'object_group_array.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ObjectGroupArray extends ObjectGroupArray {
  @override
  final BuiltList<ObjectGroupRead> data;
  @override
  final Meta meta;

  factory _$ObjectGroupArray(
          [void Function(ObjectGroupArrayBuilder)? updates]) =>
      (ObjectGroupArrayBuilder()..update(updates))._build();

  _$ObjectGroupArray._({required this.data, required this.meta}) : super._();
  @override
  ObjectGroupArray rebuild(void Function(ObjectGroupArrayBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ObjectGroupArrayBuilder toBuilder() =>
      ObjectGroupArrayBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ObjectGroupArray &&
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
    return (newBuiltValueToStringHelper(r'ObjectGroupArray')
          ..add('data', data)
          ..add('meta', meta))
        .toString();
  }
}

class ObjectGroupArrayBuilder
    implements Builder<ObjectGroupArray, ObjectGroupArrayBuilder> {
  _$ObjectGroupArray? _$v;

  ListBuilder<ObjectGroupRead>? _data;
  ListBuilder<ObjectGroupRead> get data =>
      _$this._data ??= ListBuilder<ObjectGroupRead>();
  set data(ListBuilder<ObjectGroupRead>? data) => _$this._data = data;

  MetaBuilder? _meta;
  MetaBuilder get meta => _$this._meta ??= MetaBuilder();
  set meta(MetaBuilder? meta) => _$this._meta = meta;

  ObjectGroupArrayBuilder() {
    ObjectGroupArray._defaults(this);
  }

  ObjectGroupArrayBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _data = $v.data.toBuilder();
      _meta = $v.meta.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ObjectGroupArray other) {
    _$v = other as _$ObjectGroupArray;
  }

  @override
  void update(void Function(ObjectGroupArrayBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ObjectGroupArray build() => _build();

  _$ObjectGroupArray _build() {
    _$ObjectGroupArray _$result;
    try {
      _$result = _$v ??
          _$ObjectGroupArray._(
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
            r'ObjectGroupArray', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
