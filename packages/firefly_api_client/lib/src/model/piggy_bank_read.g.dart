// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'piggy_bank_read.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$PiggyBankRead extends PiggyBankRead {
  @override
  final String type;
  @override
  final String id;
  @override
  final PiggyBankProperties attributes;
  @override
  final ObjectLink links;

  factory _$PiggyBankRead([void Function(PiggyBankReadBuilder)? updates]) =>
      (PiggyBankReadBuilder()..update(updates))._build();

  _$PiggyBankRead._(
      {required this.type,
      required this.id,
      required this.attributes,
      required this.links})
      : super._();
  @override
  PiggyBankRead rebuild(void Function(PiggyBankReadBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  PiggyBankReadBuilder toBuilder() => PiggyBankReadBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is PiggyBankRead &&
        type == other.type &&
        id == other.id &&
        attributes == other.attributes &&
        links == other.links;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, type.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, attributes.hashCode);
    _$hash = $jc(_$hash, links.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'PiggyBankRead')
          ..add('type', type)
          ..add('id', id)
          ..add('attributes', attributes)
          ..add('links', links))
        .toString();
  }
}

class PiggyBankReadBuilder
    implements Builder<PiggyBankRead, PiggyBankReadBuilder> {
  _$PiggyBankRead? _$v;

  String? _type;
  String? get type => _$this._type;
  set type(String? type) => _$this._type = type;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  PiggyBankPropertiesBuilder? _attributes;
  PiggyBankPropertiesBuilder get attributes =>
      _$this._attributes ??= PiggyBankPropertiesBuilder();
  set attributes(PiggyBankPropertiesBuilder? attributes) =>
      _$this._attributes = attributes;

  ObjectLinkBuilder? _links;
  ObjectLinkBuilder get links => _$this._links ??= ObjectLinkBuilder();
  set links(ObjectLinkBuilder? links) => _$this._links = links;

  PiggyBankReadBuilder() {
    PiggyBankRead._defaults(this);
  }

  PiggyBankReadBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _type = $v.type;
      _id = $v.id;
      _attributes = $v.attributes.toBuilder();
      _links = $v.links.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(PiggyBankRead other) {
    _$v = other as _$PiggyBankRead;
  }

  @override
  void update(void Function(PiggyBankReadBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  PiggyBankRead build() => _build();

  _$PiggyBankRead _build() {
    _$PiggyBankRead _$result;
    try {
      _$result = _$v ??
          _$PiggyBankRead._(
            type: BuiltValueNullFieldError.checkNotNull(
                type, r'PiggyBankRead', 'type'),
            id: BuiltValueNullFieldError.checkNotNull(
                id, r'PiggyBankRead', 'id'),
            attributes: attributes.build(),
            links: links.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'attributes';
        attributes.build();
        _$failedField = 'links';
        links.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'PiggyBankRead', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
