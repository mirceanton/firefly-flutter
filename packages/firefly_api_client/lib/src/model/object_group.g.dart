// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'object_group.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ObjectGroup extends ObjectGroup {
  @override
  final DateTime? createdAt;
  @override
  final DateTime? updatedAt;
  @override
  final String title;
  @override
  final int order;

  factory _$ObjectGroup([void Function(ObjectGroupBuilder)? updates]) =>
      (ObjectGroupBuilder()..update(updates))._build();

  _$ObjectGroup._(
      {this.createdAt,
      this.updatedAt,
      required this.title,
      required this.order})
      : super._();
  @override
  ObjectGroup rebuild(void Function(ObjectGroupBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ObjectGroupBuilder toBuilder() => ObjectGroupBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ObjectGroup &&
        createdAt == other.createdAt &&
        updatedAt == other.updatedAt &&
        title == other.title &&
        order == other.order;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, createdAt.hashCode);
    _$hash = $jc(_$hash, updatedAt.hashCode);
    _$hash = $jc(_$hash, title.hashCode);
    _$hash = $jc(_$hash, order.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ObjectGroup')
          ..add('createdAt', createdAt)
          ..add('updatedAt', updatedAt)
          ..add('title', title)
          ..add('order', order))
        .toString();
  }
}

class ObjectGroupBuilder implements Builder<ObjectGroup, ObjectGroupBuilder> {
  _$ObjectGroup? _$v;

  DateTime? _createdAt;
  DateTime? get createdAt => _$this._createdAt;
  set createdAt(DateTime? createdAt) => _$this._createdAt = createdAt;

  DateTime? _updatedAt;
  DateTime? get updatedAt => _$this._updatedAt;
  set updatedAt(DateTime? updatedAt) => _$this._updatedAt = updatedAt;

  String? _title;
  String? get title => _$this._title;
  set title(String? title) => _$this._title = title;

  int? _order;
  int? get order => _$this._order;
  set order(int? order) => _$this._order = order;

  ObjectGroupBuilder() {
    ObjectGroup._defaults(this);
  }

  ObjectGroupBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _createdAt = $v.createdAt;
      _updatedAt = $v.updatedAt;
      _title = $v.title;
      _order = $v.order;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ObjectGroup other) {
    _$v = other as _$ObjectGroup;
  }

  @override
  void update(void Function(ObjectGroupBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ObjectGroup build() => _build();

  _$ObjectGroup _build() {
    final _$result = _$v ??
        _$ObjectGroup._(
          createdAt: createdAt,
          updatedAt: updatedAt,
          title: BuiltValueNullFieldError.checkNotNull(
              title, r'ObjectGroup', 'title'),
          order: BuiltValueNullFieldError.checkNotNull(
              order, r'ObjectGroup', 'order'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
