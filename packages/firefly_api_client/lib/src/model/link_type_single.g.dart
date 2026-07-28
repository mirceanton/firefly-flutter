// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'link_type_single.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$LinkTypeSingle extends LinkTypeSingle {
  @override
  final LinkTypeRead data;

  factory _$LinkTypeSingle([void Function(LinkTypeSingleBuilder)? updates]) =>
      (LinkTypeSingleBuilder()..update(updates))._build();

  _$LinkTypeSingle._({required this.data}) : super._();
  @override
  LinkTypeSingle rebuild(void Function(LinkTypeSingleBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  LinkTypeSingleBuilder toBuilder() => LinkTypeSingleBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is LinkTypeSingle && data == other.data;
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
    return (newBuiltValueToStringHelper(r'LinkTypeSingle')..add('data', data))
        .toString();
  }
}

class LinkTypeSingleBuilder
    implements Builder<LinkTypeSingle, LinkTypeSingleBuilder> {
  _$LinkTypeSingle? _$v;

  LinkTypeReadBuilder? _data;
  LinkTypeReadBuilder get data => _$this._data ??= LinkTypeReadBuilder();
  set data(LinkTypeReadBuilder? data) => _$this._data = data;

  LinkTypeSingleBuilder() {
    LinkTypeSingle._defaults(this);
  }

  LinkTypeSingleBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _data = $v.data.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(LinkTypeSingle other) {
    _$v = other as _$LinkTypeSingle;
  }

  @override
  void update(void Function(LinkTypeSingleBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  LinkTypeSingle build() => _build();

  _$LinkTypeSingle _build() {
    _$LinkTypeSingle _$result;
    try {
      _$result = _$v ??
          _$LinkTypeSingle._(
            data: data.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'data';
        data.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'LinkTypeSingle', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
