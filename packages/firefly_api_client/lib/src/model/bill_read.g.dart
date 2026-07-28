// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bill_read.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$BillRead extends BillRead {
  @override
  final String type;
  @override
  final String id;
  @override
  final BillProperties attributes;

  factory _$BillRead([void Function(BillReadBuilder)? updates]) =>
      (BillReadBuilder()..update(updates))._build();

  _$BillRead._({required this.type, required this.id, required this.attributes})
      : super._();
  @override
  BillRead rebuild(void Function(BillReadBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  BillReadBuilder toBuilder() => BillReadBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is BillRead &&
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
    return (newBuiltValueToStringHelper(r'BillRead')
          ..add('type', type)
          ..add('id', id)
          ..add('attributes', attributes))
        .toString();
  }
}

class BillReadBuilder implements Builder<BillRead, BillReadBuilder> {
  _$BillRead? _$v;

  String? _type;
  String? get type => _$this._type;
  set type(String? type) => _$this._type = type;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  BillPropertiesBuilder? _attributes;
  BillPropertiesBuilder get attributes =>
      _$this._attributes ??= BillPropertiesBuilder();
  set attributes(BillPropertiesBuilder? attributes) =>
      _$this._attributes = attributes;

  BillReadBuilder() {
    BillRead._defaults(this);
  }

  BillReadBuilder get _$this {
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
  void replace(BillRead other) {
    _$v = other as _$BillRead;
  }

  @override
  void update(void Function(BillReadBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  BillRead build() => _build();

  _$BillRead _build() {
    _$BillRead _$result;
    try {
      _$result = _$v ??
          _$BillRead._(
            type: BuiltValueNullFieldError.checkNotNull(
                type, r'BillRead', 'type'),
            id: BuiltValueNullFieldError.checkNotNull(id, r'BillRead', 'id'),
            attributes: attributes.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'attributes';
        attributes.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'BillRead', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
