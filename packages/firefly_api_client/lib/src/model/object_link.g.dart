// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'object_link.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ObjectLink extends ObjectLink {
  @override
  final String? self;
  @override
  final ObjectLink0? n0;

  factory _$ObjectLink([void Function(ObjectLinkBuilder)? updates]) =>
      (ObjectLinkBuilder()..update(updates))._build();

  _$ObjectLink._({this.self, this.n0}) : super._();
  @override
  ObjectLink rebuild(void Function(ObjectLinkBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ObjectLinkBuilder toBuilder() => ObjectLinkBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ObjectLink && self == other.self && n0 == other.n0;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, self.hashCode);
    _$hash = $jc(_$hash, n0.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ObjectLink')
          ..add('self', self)
          ..add('n0', n0))
        .toString();
  }
}

class ObjectLinkBuilder implements Builder<ObjectLink, ObjectLinkBuilder> {
  _$ObjectLink? _$v;

  String? _self;
  String? get self => _$this._self;
  set self(String? self) => _$this._self = self;

  ObjectLink0Builder? _n0;
  ObjectLink0Builder get n0 => _$this._n0 ??= ObjectLink0Builder();
  set n0(ObjectLink0Builder? n0) => _$this._n0 = n0;

  ObjectLinkBuilder() {
    ObjectLink._defaults(this);
  }

  ObjectLinkBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _self = $v.self;
      _n0 = $v.n0?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ObjectLink other) {
    _$v = other as _$ObjectLink;
  }

  @override
  void update(void Function(ObjectLinkBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ObjectLink build() => _build();

  _$ObjectLink _build() {
    _$ObjectLink _$result;
    try {
      _$result = _$v ??
          _$ObjectLink._(
            self: self,
            n0: _n0?.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'n0';
        _n0?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'ObjectLink', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
