// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'attachment_array.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$AttachmentArray extends AttachmentArray {
  @override
  final BuiltList<AttachmentRead> data;
  @override
  final Meta meta;

  factory _$AttachmentArray([void Function(AttachmentArrayBuilder)? updates]) =>
      (AttachmentArrayBuilder()..update(updates))._build();

  _$AttachmentArray._({required this.data, required this.meta}) : super._();
  @override
  AttachmentArray rebuild(void Function(AttachmentArrayBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  AttachmentArrayBuilder toBuilder() => AttachmentArrayBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is AttachmentArray && data == other.data && meta == other.meta;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, data.hashCode);
    _$hash = $jc(_$hash, meta.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'AttachmentArray')
          ..add('data', data)
          ..add('meta', meta))
        .toString();
  }
}

class AttachmentArrayBuilder
    implements Builder<AttachmentArray, AttachmentArrayBuilder> {
  _$AttachmentArray? _$v;

  ListBuilder<AttachmentRead>? _data;
  ListBuilder<AttachmentRead> get data =>
      _$this._data ??= ListBuilder<AttachmentRead>();
  set data(ListBuilder<AttachmentRead>? data) => _$this._data = data;

  MetaBuilder? _meta;
  MetaBuilder get meta => _$this._meta ??= MetaBuilder();
  set meta(MetaBuilder? meta) => _$this._meta = meta;

  AttachmentArrayBuilder() {
    AttachmentArray._defaults(this);
  }

  AttachmentArrayBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _data = $v.data.toBuilder();
      _meta = $v.meta.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(AttachmentArray other) {
    _$v = other as _$AttachmentArray;
  }

  @override
  void update(void Function(AttachmentArrayBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  AttachmentArray build() => _build();

  _$AttachmentArray _build() {
    _$AttachmentArray _$result;
    try {
      _$result = _$v ??
          _$AttachmentArray._(
            data: data.build(),
            meta: meta.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'data';
        data.build();
        _$failedField = 'meta';
        meta.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'AttachmentArray', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
