// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rule_read.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$RuleRead extends RuleRead {
  @override
  final String type;
  @override
  final String id;
  @override
  final Rule attributes;
  @override
  final ObjectLink links;

  factory _$RuleRead([void Function(RuleReadBuilder)? updates]) =>
      (RuleReadBuilder()..update(updates))._build();

  _$RuleRead._(
      {required this.type,
      required this.id,
      required this.attributes,
      required this.links})
      : super._();
  @override
  RuleRead rebuild(void Function(RuleReadBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  RuleReadBuilder toBuilder() => RuleReadBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is RuleRead &&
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
    return (newBuiltValueToStringHelper(r'RuleRead')
          ..add('type', type)
          ..add('id', id)
          ..add('attributes', attributes)
          ..add('links', links))
        .toString();
  }
}

class RuleReadBuilder implements Builder<RuleRead, RuleReadBuilder> {
  _$RuleRead? _$v;

  String? _type;
  String? get type => _$this._type;
  set type(String? type) => _$this._type = type;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  RuleBuilder? _attributes;
  RuleBuilder get attributes => _$this._attributes ??= RuleBuilder();
  set attributes(RuleBuilder? attributes) => _$this._attributes = attributes;

  ObjectLinkBuilder? _links;
  ObjectLinkBuilder get links => _$this._links ??= ObjectLinkBuilder();
  set links(ObjectLinkBuilder? links) => _$this._links = links;

  RuleReadBuilder() {
    RuleRead._defaults(this);
  }

  RuleReadBuilder get _$this {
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
  void replace(RuleRead other) {
    _$v = other as _$RuleRead;
  }

  @override
  void update(void Function(RuleReadBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  RuleRead build() => _build();

  _$RuleRead _build() {
    _$RuleRead _$result;
    try {
      _$result = _$v ??
          _$RuleRead._(
            type: BuiltValueNullFieldError.checkNotNull(
                type, r'RuleRead', 'type'),
            id: BuiltValueNullFieldError.checkNotNull(id, r'RuleRead', 'id'),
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
            r'RuleRead', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
