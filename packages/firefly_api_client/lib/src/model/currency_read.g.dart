// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'currency_read.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$CurrencyRead extends CurrencyRead {
  @override
  final String type;
  @override
  final String id;
  @override
  final CurrencyProperties attributes;

  factory _$CurrencyRead([void Function(CurrencyReadBuilder)? updates]) =>
      (CurrencyReadBuilder()..update(updates))._build();

  _$CurrencyRead._(
      {required this.type, required this.id, required this.attributes})
      : super._();
  @override
  CurrencyRead rebuild(void Function(CurrencyReadBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  CurrencyReadBuilder toBuilder() => CurrencyReadBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is CurrencyRead &&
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
    return (newBuiltValueToStringHelper(r'CurrencyRead')
          ..add('type', type)
          ..add('id', id)
          ..add('attributes', attributes))
        .toString();
  }
}

class CurrencyReadBuilder
    implements Builder<CurrencyRead, CurrencyReadBuilder> {
  _$CurrencyRead? _$v;

  String? _type;
  String? get type => _$this._type;
  set type(String? type) => _$this._type = type;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  CurrencyPropertiesBuilder? _attributes;
  CurrencyPropertiesBuilder get attributes =>
      _$this._attributes ??= CurrencyPropertiesBuilder();
  set attributes(CurrencyPropertiesBuilder? attributes) =>
      _$this._attributes = attributes;

  CurrencyReadBuilder() {
    CurrencyRead._defaults(this);
  }

  CurrencyReadBuilder get _$this {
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
  void replace(CurrencyRead other) {
    _$v = other as _$CurrencyRead;
  }

  @override
  void update(void Function(CurrencyReadBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  CurrencyRead build() => _build();

  _$CurrencyRead _build() {
    _$CurrencyRead _$result;
    try {
      _$result = _$v ??
          _$CurrencyRead._(
            type: BuiltValueNullFieldError.checkNotNull(
                type, r'CurrencyRead', 'type'),
            id: BuiltValueNullFieldError.checkNotNull(
                id, r'CurrencyRead', 'id'),
            attributes: attributes.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'attributes';
        attributes.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'CurrencyRead', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
