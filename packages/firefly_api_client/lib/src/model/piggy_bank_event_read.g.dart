// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'piggy_bank_event_read.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$PiggyBankEventRead extends PiggyBankEventRead {
  @override
  final String type;
  @override
  final String id;
  @override
  final PiggyBankEventProperties attributes;
  @override
  final ObjectLink links;

  factory _$PiggyBankEventRead(
          [void Function(PiggyBankEventReadBuilder)? updates]) =>
      (PiggyBankEventReadBuilder()..update(updates))._build();

  _$PiggyBankEventRead._(
      {required this.type,
      required this.id,
      required this.attributes,
      required this.links})
      : super._();
  @override
  PiggyBankEventRead rebuild(
          void Function(PiggyBankEventReadBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  PiggyBankEventReadBuilder toBuilder() =>
      PiggyBankEventReadBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is PiggyBankEventRead &&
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
    return (newBuiltValueToStringHelper(r'PiggyBankEventRead')
          ..add('type', type)
          ..add('id', id)
          ..add('attributes', attributes)
          ..add('links', links))
        .toString();
  }
}

class PiggyBankEventReadBuilder
    implements Builder<PiggyBankEventRead, PiggyBankEventReadBuilder> {
  _$PiggyBankEventRead? _$v;

  String? _type;
  String? get type => _$this._type;
  set type(String? type) => _$this._type = type;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  PiggyBankEventPropertiesBuilder? _attributes;
  PiggyBankEventPropertiesBuilder get attributes =>
      _$this._attributes ??= PiggyBankEventPropertiesBuilder();
  set attributes(PiggyBankEventPropertiesBuilder? attributes) =>
      _$this._attributes = attributes;

  ObjectLinkBuilder? _links;
  ObjectLinkBuilder get links => _$this._links ??= ObjectLinkBuilder();
  set links(ObjectLinkBuilder? links) => _$this._links = links;

  PiggyBankEventReadBuilder() {
    PiggyBankEventRead._defaults(this);
  }

  PiggyBankEventReadBuilder get _$this {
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
  void replace(PiggyBankEventRead other) {
    _$v = other as _$PiggyBankEventRead;
  }

  @override
  void update(void Function(PiggyBankEventReadBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  PiggyBankEventRead build() => _build();

  _$PiggyBankEventRead _build() {
    _$PiggyBankEventRead _$result;
    try {
      _$result = _$v ??
          _$PiggyBankEventRead._(
            type: BuiltValueNullFieldError.checkNotNull(
                type, r'PiggyBankEventRead', 'type'),
            id: BuiltValueNullFieldError.checkNotNull(
                id, r'PiggyBankEventRead', 'id'),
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
            r'PiggyBankEventRead', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
