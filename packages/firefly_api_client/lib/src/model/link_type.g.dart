// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'link_type.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$LinkType extends LinkType {
  @override
  final String name;
  @override
  final String inward;
  @override
  final String outward;
  @override
  final bool? editable;

  factory _$LinkType([void Function(LinkTypeBuilder)? updates]) =>
      (LinkTypeBuilder()..update(updates))._build();

  _$LinkType._(
      {required this.name,
      required this.inward,
      required this.outward,
      this.editable})
      : super._();
  @override
  LinkType rebuild(void Function(LinkTypeBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  LinkTypeBuilder toBuilder() => LinkTypeBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is LinkType &&
        name == other.name &&
        inward == other.inward &&
        outward == other.outward &&
        editable == other.editable;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, inward.hashCode);
    _$hash = $jc(_$hash, outward.hashCode);
    _$hash = $jc(_$hash, editable.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'LinkType')
          ..add('name', name)
          ..add('inward', inward)
          ..add('outward', outward)
          ..add('editable', editable))
        .toString();
  }
}

class LinkTypeBuilder implements Builder<LinkType, LinkTypeBuilder> {
  _$LinkType? _$v;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  String? _inward;
  String? get inward => _$this._inward;
  set inward(String? inward) => _$this._inward = inward;

  String? _outward;
  String? get outward => _$this._outward;
  set outward(String? outward) => _$this._outward = outward;

  bool? _editable;
  bool? get editable => _$this._editable;
  set editable(bool? editable) => _$this._editable = editable;

  LinkTypeBuilder() {
    LinkType._defaults(this);
  }

  LinkTypeBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _name = $v.name;
      _inward = $v.inward;
      _outward = $v.outward;
      _editable = $v.editable;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(LinkType other) {
    _$v = other as _$LinkType;
  }

  @override
  void update(void Function(LinkTypeBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  LinkType build() => _build();

  _$LinkType _build() {
    final _$result = _$v ??
        _$LinkType._(
          name:
              BuiltValueNullFieldError.checkNotNull(name, r'LinkType', 'name'),
          inward: BuiltValueNullFieldError.checkNotNull(
              inward, r'LinkType', 'inward'),
          outward: BuiltValueNullFieldError.checkNotNull(
              outward, r'LinkType', 'outward'),
          editable: editable,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
