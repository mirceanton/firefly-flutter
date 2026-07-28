// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'attachment_update.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$AttachmentUpdate extends AttachmentUpdate {
  @override
  final String? filename;
  @override
  final String? title;
  @override
  final String? notes;

  factory _$AttachmentUpdate(
          [void Function(AttachmentUpdateBuilder)? updates]) =>
      (AttachmentUpdateBuilder()..update(updates))._build();

  _$AttachmentUpdate._({this.filename, this.title, this.notes}) : super._();
  @override
  AttachmentUpdate rebuild(void Function(AttachmentUpdateBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  AttachmentUpdateBuilder toBuilder() =>
      AttachmentUpdateBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is AttachmentUpdate &&
        filename == other.filename &&
        title == other.title &&
        notes == other.notes;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, filename.hashCode);
    _$hash = $jc(_$hash, title.hashCode);
    _$hash = $jc(_$hash, notes.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'AttachmentUpdate')
          ..add('filename', filename)
          ..add('title', title)
          ..add('notes', notes))
        .toString();
  }
}

class AttachmentUpdateBuilder
    implements Builder<AttachmentUpdate, AttachmentUpdateBuilder> {
  _$AttachmentUpdate? _$v;

  String? _filename;
  String? get filename => _$this._filename;
  set filename(String? filename) => _$this._filename = filename;

  String? _title;
  String? get title => _$this._title;
  set title(String? title) => _$this._title = title;

  String? _notes;
  String? get notes => _$this._notes;
  set notes(String? notes) => _$this._notes = notes;

  AttachmentUpdateBuilder() {
    AttachmentUpdate._defaults(this);
  }

  AttachmentUpdateBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _filename = $v.filename;
      _title = $v.title;
      _notes = $v.notes;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(AttachmentUpdate other) {
    _$v = other as _$AttachmentUpdate;
  }

  @override
  void update(void Function(AttachmentUpdateBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  AttachmentUpdate build() => _build();

  _$AttachmentUpdate _build() {
    final _$result = _$v ??
        _$AttachmentUpdate._(
          filename: filename,
          title: title,
          notes: notes,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
