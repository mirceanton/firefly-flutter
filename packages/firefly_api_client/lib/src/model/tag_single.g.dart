// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tag_single.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$TagSingle extends TagSingle {
  @override
  final TagRead data;

  factory _$TagSingle([void Function(TagSingleBuilder)? updates]) =>
      (TagSingleBuilder()..update(updates))._build();

  _$TagSingle._({required this.data}) : super._();
  @override
  TagSingle rebuild(void Function(TagSingleBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  TagSingleBuilder toBuilder() => TagSingleBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is TagSingle && data == other.data;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, data.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'TagSingle')..add('data', data))
        .toString();
  }
}

class TagSingleBuilder implements Builder<TagSingle, TagSingleBuilder> {
  _$TagSingle? _$v;

  TagReadBuilder? _data;
  TagReadBuilder get data => _$this._data ??= TagReadBuilder();
  set data(TagReadBuilder? data) => _$this._data = data;

  TagSingleBuilder() {
    TagSingle._defaults(this);
  }

  TagSingleBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _data = $v.data.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(TagSingle other) {
    _$v = other as _$TagSingle;
  }

  @override
  void update(void Function(TagSingleBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  TagSingle build() => _build();

  _$TagSingle _build() {
    _$TagSingle _$result;
    try {
      _$result = _$v ??
          _$TagSingle._(
            data: data.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'data';
        data.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'TagSingle', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
