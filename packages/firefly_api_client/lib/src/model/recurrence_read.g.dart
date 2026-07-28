// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'recurrence_read.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$RecurrenceRead extends RecurrenceRead {
  @override
  final String type;
  @override
  final String id;
  @override
  final RecurrenceProperties attributes;
  @override
  final ObjectLink links;

  factory _$RecurrenceRead([void Function(RecurrenceReadBuilder)? updates]) =>
      (RecurrenceReadBuilder()..update(updates))._build();

  _$RecurrenceRead._(
      {required this.type,
      required this.id,
      required this.attributes,
      required this.links})
      : super._();
  @override
  RecurrenceRead rebuild(void Function(RecurrenceReadBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  RecurrenceReadBuilder toBuilder() => RecurrenceReadBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is RecurrenceRead &&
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
    return (newBuiltValueToStringHelper(r'RecurrenceRead')
          ..add('type', type)
          ..add('id', id)
          ..add('attributes', attributes)
          ..add('links', links))
        .toString();
  }
}

class RecurrenceReadBuilder
    implements Builder<RecurrenceRead, RecurrenceReadBuilder> {
  _$RecurrenceRead? _$v;

  String? _type;
  String? get type => _$this._type;
  set type(String? type) => _$this._type = type;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  RecurrencePropertiesBuilder? _attributes;
  RecurrencePropertiesBuilder get attributes =>
      _$this._attributes ??= RecurrencePropertiesBuilder();
  set attributes(RecurrencePropertiesBuilder? attributes) =>
      _$this._attributes = attributes;

  ObjectLinkBuilder? _links;
  ObjectLinkBuilder get links => _$this._links ??= ObjectLinkBuilder();
  set links(ObjectLinkBuilder? links) => _$this._links = links;

  RecurrenceReadBuilder() {
    RecurrenceRead._defaults(this);
  }

  RecurrenceReadBuilder get _$this {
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
  void replace(RecurrenceRead other) {
    _$v = other as _$RecurrenceRead;
  }

  @override
  void update(void Function(RecurrenceReadBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  RecurrenceRead build() => _build();

  _$RecurrenceRead _build() {
    _$RecurrenceRead _$result;
    try {
      _$result = _$v ??
          _$RecurrenceRead._(
            type: BuiltValueNullFieldError.checkNotNull(
                type, r'RecurrenceRead', 'type'),
            id: BuiltValueNullFieldError.checkNotNull(
                id, r'RecurrenceRead', 'id'),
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
            r'RecurrenceRead', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
