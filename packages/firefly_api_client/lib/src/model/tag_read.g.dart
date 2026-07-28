// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tag_read.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$TagRead extends TagRead {
  @override
  final String type;
  @override
  final String id;
  @override
  final TagModel attributes;
  @override
  final ObjectLink links;

  factory _$TagRead([void Function(TagReadBuilder)? updates]) =>
      (TagReadBuilder()..update(updates))._build();

  _$TagRead._(
      {required this.type,
      required this.id,
      required this.attributes,
      required this.links})
      : super._();
  @override
  TagRead rebuild(void Function(TagReadBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  TagReadBuilder toBuilder() => TagReadBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is TagRead &&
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
    return (newBuiltValueToStringHelper(r'TagRead')
          ..add('type', type)
          ..add('id', id)
          ..add('attributes', attributes)
          ..add('links', links))
        .toString();
  }
}

class TagReadBuilder implements Builder<TagRead, TagReadBuilder> {
  _$TagRead? _$v;

  String? _type;
  String? get type => _$this._type;
  set type(String? type) => _$this._type = type;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  TagModelBuilder? _attributes;
  TagModelBuilder get attributes => _$this._attributes ??= TagModelBuilder();
  set attributes(TagModelBuilder? attributes) =>
      _$this._attributes = attributes;

  ObjectLinkBuilder? _links;
  ObjectLinkBuilder get links => _$this._links ??= ObjectLinkBuilder();
  set links(ObjectLinkBuilder? links) => _$this._links = links;

  TagReadBuilder() {
    TagRead._defaults(this);
  }

  TagReadBuilder get _$this {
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
  void replace(TagRead other) {
    _$v = other as _$TagRead;
  }

  @override
  void update(void Function(TagReadBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  TagRead build() => _build();

  _$TagRead _build() {
    _$TagRead _$result;
    try {
      _$result = _$v ??
          _$TagRead._(
            type:
                BuiltValueNullFieldError.checkNotNull(type, r'TagRead', 'type'),
            id: BuiltValueNullFieldError.checkNotNull(id, r'TagRead', 'id'),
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
            r'TagRead', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
