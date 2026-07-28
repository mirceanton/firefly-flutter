// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'link_type_read.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$LinkTypeRead extends LinkTypeRead {
  @override
  final String type;
  @override
  final String id;
  @override
  final LinkType attributes;
  @override
  final ObjectLink links;

  factory _$LinkTypeRead([void Function(LinkTypeReadBuilder)? updates]) =>
      (LinkTypeReadBuilder()..update(updates))._build();

  _$LinkTypeRead._(
      {required this.type,
      required this.id,
      required this.attributes,
      required this.links})
      : super._();
  @override
  LinkTypeRead rebuild(void Function(LinkTypeReadBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  LinkTypeReadBuilder toBuilder() => LinkTypeReadBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is LinkTypeRead &&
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
    return (newBuiltValueToStringHelper(r'LinkTypeRead')
          ..add('type', type)
          ..add('id', id)
          ..add('attributes', attributes)
          ..add('links', links))
        .toString();
  }
}

class LinkTypeReadBuilder
    implements Builder<LinkTypeRead, LinkTypeReadBuilder> {
  _$LinkTypeRead? _$v;

  String? _type;
  String? get type => _$this._type;
  set type(String? type) => _$this._type = type;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  LinkTypeBuilder? _attributes;
  LinkTypeBuilder get attributes => _$this._attributes ??= LinkTypeBuilder();
  set attributes(LinkTypeBuilder? attributes) =>
      _$this._attributes = attributes;

  ObjectLinkBuilder? _links;
  ObjectLinkBuilder get links => _$this._links ??= ObjectLinkBuilder();
  set links(ObjectLinkBuilder? links) => _$this._links = links;

  LinkTypeReadBuilder() {
    LinkTypeRead._defaults(this);
  }

  LinkTypeReadBuilder get _$this {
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
  void replace(LinkTypeRead other) {
    _$v = other as _$LinkTypeRead;
  }

  @override
  void update(void Function(LinkTypeReadBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  LinkTypeRead build() => _build();

  _$LinkTypeRead _build() {
    _$LinkTypeRead _$result;
    try {
      _$result = _$v ??
          _$LinkTypeRead._(
            type: BuiltValueNullFieldError.checkNotNull(
                type, r'LinkTypeRead', 'type'),
            id: BuiltValueNullFieldError.checkNotNull(
                id, r'LinkTypeRead', 'id'),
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
            r'LinkTypeRead', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
