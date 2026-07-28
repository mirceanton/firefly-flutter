// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transaction_link_read.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$TransactionLinkRead extends TransactionLinkRead {
  @override
  final String type;
  @override
  final String id;
  @override
  final TransactionLink attributes;
  @override
  final ObjectLink links;

  factory _$TransactionLinkRead(
          [void Function(TransactionLinkReadBuilder)? updates]) =>
      (TransactionLinkReadBuilder()..update(updates))._build();

  _$TransactionLinkRead._(
      {required this.type,
      required this.id,
      required this.attributes,
      required this.links})
      : super._();
  @override
  TransactionLinkRead rebuild(
          void Function(TransactionLinkReadBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  TransactionLinkReadBuilder toBuilder() =>
      TransactionLinkReadBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is TransactionLinkRead &&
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
    return (newBuiltValueToStringHelper(r'TransactionLinkRead')
          ..add('type', type)
          ..add('id', id)
          ..add('attributes', attributes)
          ..add('links', links))
        .toString();
  }
}

class TransactionLinkReadBuilder
    implements Builder<TransactionLinkRead, TransactionLinkReadBuilder> {
  _$TransactionLinkRead? _$v;

  String? _type;
  String? get type => _$this._type;
  set type(String? type) => _$this._type = type;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  TransactionLinkBuilder? _attributes;
  TransactionLinkBuilder get attributes =>
      _$this._attributes ??= TransactionLinkBuilder();
  set attributes(TransactionLinkBuilder? attributes) =>
      _$this._attributes = attributes;

  ObjectLinkBuilder? _links;
  ObjectLinkBuilder get links => _$this._links ??= ObjectLinkBuilder();
  set links(ObjectLinkBuilder? links) => _$this._links = links;

  TransactionLinkReadBuilder() {
    TransactionLinkRead._defaults(this);
  }

  TransactionLinkReadBuilder get _$this {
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
  void replace(TransactionLinkRead other) {
    _$v = other as _$TransactionLinkRead;
  }

  @override
  void update(void Function(TransactionLinkReadBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  TransactionLinkRead build() => _build();

  _$TransactionLinkRead _build() {
    _$TransactionLinkRead _$result;
    try {
      _$result = _$v ??
          _$TransactionLinkRead._(
            type: BuiltValueNullFieldError.checkNotNull(
                type, r'TransactionLinkRead', 'type'),
            id: BuiltValueNullFieldError.checkNotNull(
                id, r'TransactionLinkRead', 'id'),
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
            r'TransactionLinkRead', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
