// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'link_type_update.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$LinkTypeUpdate extends LinkTypeUpdate {
  @override
  final String? name;
  @override
  final String? inward;
  @override
  final String? outward;

  factory _$LinkTypeUpdate([void Function(LinkTypeUpdateBuilder)? updates]) =>
      (LinkTypeUpdateBuilder()..update(updates))._build();

  _$LinkTypeUpdate._({this.name, this.inward, this.outward}) : super._();
  @override
  LinkTypeUpdate rebuild(void Function(LinkTypeUpdateBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  LinkTypeUpdateBuilder toBuilder() => LinkTypeUpdateBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is LinkTypeUpdate &&
        name == other.name &&
        inward == other.inward &&
        outward == other.outward;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, inward.hashCode);
    _$hash = $jc(_$hash, outward.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'LinkTypeUpdate')
          ..add('name', name)
          ..add('inward', inward)
          ..add('outward', outward))
        .toString();
  }
}

class LinkTypeUpdateBuilder
    implements Builder<LinkTypeUpdate, LinkTypeUpdateBuilder> {
  _$LinkTypeUpdate? _$v;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  String? _inward;
  String? get inward => _$this._inward;
  set inward(String? inward) => _$this._inward = inward;

  String? _outward;
  String? get outward => _$this._outward;
  set outward(String? outward) => _$this._outward = outward;

  LinkTypeUpdateBuilder() {
    LinkTypeUpdate._defaults(this);
  }

  LinkTypeUpdateBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _name = $v.name;
      _inward = $v.inward;
      _outward = $v.outward;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(LinkTypeUpdate other) {
    _$v = other as _$LinkTypeUpdate;
  }

  @override
  void update(void Function(LinkTypeUpdateBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  LinkTypeUpdate build() => _build();

  _$LinkTypeUpdate _build() {
    final _$result = _$v ??
        _$LinkTypeUpdate._(
          name: name,
          inward: inward,
          outward: outward,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
