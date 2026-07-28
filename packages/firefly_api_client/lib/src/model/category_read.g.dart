// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'category_read.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$CategoryRead extends CategoryRead {
  @override
  final String type;
  @override
  final String id;
  @override
  final CategoryProperties attributes;

  factory _$CategoryRead([void Function(CategoryReadBuilder)? updates]) =>
      (CategoryReadBuilder()..update(updates))._build();

  _$CategoryRead._(
      {required this.type, required this.id, required this.attributes})
      : super._();
  @override
  CategoryRead rebuild(void Function(CategoryReadBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  CategoryReadBuilder toBuilder() => CategoryReadBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is CategoryRead &&
        type == other.type &&
        id == other.id &&
        attributes == other.attributes;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, type.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, attributes.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'CategoryRead')
          ..add('type', type)
          ..add('id', id)
          ..add('attributes', attributes))
        .toString();
  }
}

class CategoryReadBuilder
    implements Builder<CategoryRead, CategoryReadBuilder> {
  _$CategoryRead? _$v;

  String? _type;
  String? get type => _$this._type;
  set type(String? type) => _$this._type = type;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  CategoryPropertiesBuilder? _attributes;
  CategoryPropertiesBuilder get attributes =>
      _$this._attributes ??= CategoryPropertiesBuilder();
  set attributes(CategoryPropertiesBuilder? attributes) =>
      _$this._attributes = attributes;

  CategoryReadBuilder() {
    CategoryRead._defaults(this);
  }

  CategoryReadBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _type = $v.type;
      _id = $v.id;
      _attributes = $v.attributes.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(CategoryRead other) {
    _$v = other as _$CategoryRead;
  }

  @override
  void update(void Function(CategoryReadBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  CategoryRead build() => _build();

  _$CategoryRead _build() {
    _$CategoryRead _$result;
    try {
      _$result = _$v ??
          _$CategoryRead._(
            type: BuiltValueNullFieldError.checkNotNull(
                type, r'CategoryRead', 'type'),
            id: BuiltValueNullFieldError.checkNotNull(
                id, r'CategoryRead', 'id'),
            attributes: attributes.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'attributes';
        attributes.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'CategoryRead', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
