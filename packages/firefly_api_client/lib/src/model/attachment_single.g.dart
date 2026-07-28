// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'attachment_single.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$AttachmentSingle extends AttachmentSingle {
  @override
  final AttachmentRead data;

  factory _$AttachmentSingle(
          [void Function(AttachmentSingleBuilder)? updates]) =>
      (AttachmentSingleBuilder()..update(updates))._build();

  _$AttachmentSingle._({required this.data}) : super._();
  @override
  AttachmentSingle rebuild(void Function(AttachmentSingleBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  AttachmentSingleBuilder toBuilder() =>
      AttachmentSingleBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is AttachmentSingle && data == other.data;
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
    return (newBuiltValueToStringHelper(r'AttachmentSingle')..add('data', data))
        .toString();
  }
}

class AttachmentSingleBuilder
    implements Builder<AttachmentSingle, AttachmentSingleBuilder> {
  _$AttachmentSingle? _$v;

  AttachmentReadBuilder? _data;
  AttachmentReadBuilder get data => _$this._data ??= AttachmentReadBuilder();
  set data(AttachmentReadBuilder? data) => _$this._data = data;

  AttachmentSingleBuilder() {
    AttachmentSingle._defaults(this);
  }

  AttachmentSingleBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _data = $v.data.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(AttachmentSingle other) {
    _$v = other as _$AttachmentSingle;
  }

  @override
  void update(void Function(AttachmentSingleBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  AttachmentSingle build() => _build();

  _$AttachmentSingle _build() {
    _$AttachmentSingle _$result;
    try {
      _$result = _$v ??
          _$AttachmentSingle._(
            data: data.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'data';
        data.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'AttachmentSingle', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
