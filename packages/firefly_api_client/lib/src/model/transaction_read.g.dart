// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transaction_read.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$TransactionRead extends TransactionRead {
  @override
  final String type;
  @override
  final String id;
  @override
  final Transaction attributes;
  @override
  final ObjectLink links;

  factory _$TransactionRead([void Function(TransactionReadBuilder)? updates]) =>
      (TransactionReadBuilder()..update(updates))._build();

  _$TransactionRead._(
      {required this.type,
      required this.id,
      required this.attributes,
      required this.links})
      : super._();
  @override
  TransactionRead rebuild(void Function(TransactionReadBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  TransactionReadBuilder toBuilder() => TransactionReadBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is TransactionRead &&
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
    return (newBuiltValueToStringHelper(r'TransactionRead')
          ..add('type', type)
          ..add('id', id)
          ..add('attributes', attributes)
          ..add('links', links))
        .toString();
  }
}

class TransactionReadBuilder
    implements Builder<TransactionRead, TransactionReadBuilder> {
  _$TransactionRead? _$v;

  String? _type;
  String? get type => _$this._type;
  set type(String? type) => _$this._type = type;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  TransactionBuilder? _attributes;
  TransactionBuilder get attributes =>
      _$this._attributes ??= TransactionBuilder();
  set attributes(TransactionBuilder? attributes) =>
      _$this._attributes = attributes;

  ObjectLinkBuilder? _links;
  ObjectLinkBuilder get links => _$this._links ??= ObjectLinkBuilder();
  set links(ObjectLinkBuilder? links) => _$this._links = links;

  TransactionReadBuilder() {
    TransactionRead._defaults(this);
  }

  TransactionReadBuilder get _$this {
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
  void replace(TransactionRead other) {
    _$v = other as _$TransactionRead;
  }

  @override
  void update(void Function(TransactionReadBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  TransactionRead build() => _build();

  _$TransactionRead _build() {
    _$TransactionRead _$result;
    try {
      _$result = _$v ??
          _$TransactionRead._(
            type: BuiltValueNullFieldError.checkNotNull(
                type, r'TransactionRead', 'type'),
            id: BuiltValueNullFieldError.checkNotNull(
                id, r'TransactionRead', 'id'),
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
            r'TransactionRead', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
