// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'object_link0.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ObjectLink0 extends ObjectLink0 {
  @override
  final String? rel;
  @override
  final String? uri;

  factory _$ObjectLink0([void Function(ObjectLink0Builder)? updates]) =>
      (ObjectLink0Builder()..update(updates))._build();

  _$ObjectLink0._({this.rel, this.uri}) : super._();
  @override
  ObjectLink0 rebuild(void Function(ObjectLink0Builder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ObjectLink0Builder toBuilder() => ObjectLink0Builder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ObjectLink0 && rel == other.rel && uri == other.uri;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, rel.hashCode);
    _$hash = $jc(_$hash, uri.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ObjectLink0')
          ..add('rel', rel)
          ..add('uri', uri))
        .toString();
  }
}

class ObjectLink0Builder implements Builder<ObjectLink0, ObjectLink0Builder> {
  _$ObjectLink0? _$v;

  String? _rel;
  String? get rel => _$this._rel;
  set rel(String? rel) => _$this._rel = rel;

  String? _uri;
  String? get uri => _$this._uri;
  set uri(String? uri) => _$this._uri = uri;

  ObjectLink0Builder() {
    ObjectLink0._defaults(this);
  }

  ObjectLink0Builder get _$this {
    final $v = _$v;
    if ($v != null) {
      _rel = $v.rel;
      _uri = $v.uri;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ObjectLink0 other) {
    _$v = other as _$ObjectLink0;
  }

  @override
  void update(void Function(ObjectLink0Builder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ObjectLink0 build() => _build();

  _$ObjectLink0 _build() {
    final _$result = _$v ??
        _$ObjectLink0._(
          rel: rel,
          uri: uri,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
