// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'object_group_update.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ObjectGroupUpdate extends ObjectGroupUpdate {
  @override
  final String title;
  @override
  final int? order;

  factory _$ObjectGroupUpdate(
          [void Function(ObjectGroupUpdateBuilder)? updates]) =>
      (ObjectGroupUpdateBuilder()..update(updates))._build();

  _$ObjectGroupUpdate._({required this.title, this.order}) : super._();
  @override
  ObjectGroupUpdate rebuild(void Function(ObjectGroupUpdateBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ObjectGroupUpdateBuilder toBuilder() =>
      ObjectGroupUpdateBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ObjectGroupUpdate &&
        title == other.title &&
        order == other.order;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, title.hashCode);
    _$hash = $jc(_$hash, order.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ObjectGroupUpdate')
          ..add('title', title)
          ..add('order', order))
        .toString();
  }
}

class ObjectGroupUpdateBuilder
    implements Builder<ObjectGroupUpdate, ObjectGroupUpdateBuilder> {
  _$ObjectGroupUpdate? _$v;

  String? _title;
  String? get title => _$this._title;
  set title(String? title) => _$this._title = title;

  int? _order;
  int? get order => _$this._order;
  set order(int? order) => _$this._order = order;

  ObjectGroupUpdateBuilder() {
    ObjectGroupUpdate._defaults(this);
  }

  ObjectGroupUpdateBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _title = $v.title;
      _order = $v.order;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ObjectGroupUpdate other) {
    _$v = other as _$ObjectGroupUpdate;
  }

  @override
  void update(void Function(ObjectGroupUpdateBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ObjectGroupUpdate build() => _build();

  _$ObjectGroupUpdate _build() {
    final _$result = _$v ??
        _$ObjectGroupUpdate._(
          title: BuiltValueNullFieldError.checkNotNull(
              title, r'ObjectGroupUpdate', 'title'),
          order: order,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
