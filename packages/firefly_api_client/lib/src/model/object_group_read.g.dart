// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'object_group_read.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ObjectGroupRead extends ObjectGroupRead {
  @override
  final String type;
  @override
  final String id;
  @override
  final ObjectGroup attributes;

  factory _$ObjectGroupRead([void Function(ObjectGroupReadBuilder)? updates]) =>
      (ObjectGroupReadBuilder()..update(updates))._build();

  _$ObjectGroupRead._(
      {required this.type, required this.id, required this.attributes})
      : super._();
  @override
  ObjectGroupRead rebuild(void Function(ObjectGroupReadBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ObjectGroupReadBuilder toBuilder() => ObjectGroupReadBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ObjectGroupRead &&
        type == other.type &&
        id == other.id &&
        attributes == other.attributes;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, type.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, attributes.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ObjectGroupRead')
          ..add('type', type)
          ..add('id', id)
          ..add('attributes', attributes))
        .toString();
  }
}

class ObjectGroupReadBuilder
    implements Builder<ObjectGroupRead, ObjectGroupReadBuilder> {
  _$ObjectGroupRead? _$v;

  String? _type;
  String? get type => _$this._type;
  set type(String? type) => _$this._type = type;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  ObjectGroupBuilder? _attributes;
  ObjectGroupBuilder get attributes =>
      _$this._attributes ??= ObjectGroupBuilder();
  set attributes(ObjectGroupBuilder? attributes) =>
      _$this._attributes = attributes;

  ObjectGroupReadBuilder() {
    ObjectGroupRead._defaults(this);
  }

  ObjectGroupReadBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _type = $v.type;
      _id = $v.id;
      _attributes = $v.attributes.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ObjectGroupRead other) {
    _$v = other as _$ObjectGroupRead;
  }

  @override
  void update(void Function(ObjectGroupReadBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ObjectGroupRead build() => _build();

  _$ObjectGroupRead _build() {
    _$ObjectGroupRead _$result;
    try {
      _$result = _$v ??
          _$ObjectGroupRead._(
            type: BuiltValueNullFieldError.checkNotNull(
                type, r'ObjectGroupRead', 'type'),
            id: BuiltValueNullFieldError.checkNotNull(
                id, r'ObjectGroupRead', 'id'),
            attributes: attributes.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'attributes';
        attributes.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'ObjectGroupRead', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
