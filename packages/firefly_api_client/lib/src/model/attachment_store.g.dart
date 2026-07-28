// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'attachment_store.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$AttachmentStore extends AttachmentStore {
  @override
  final String filename;
  @override
  final AttachableType attachableType;
  @override
  final String attachableId;
  @override
  final String? title;
  @override
  final String? notes;

  factory _$AttachmentStore([void Function(AttachmentStoreBuilder)? updates]) =>
      (AttachmentStoreBuilder()..update(updates))._build();

  _$AttachmentStore._(
      {required this.filename,
      required this.attachableType,
      required this.attachableId,
      this.title,
      this.notes})
      : super._();
  @override
  AttachmentStore rebuild(void Function(AttachmentStoreBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  AttachmentStoreBuilder toBuilder() => AttachmentStoreBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is AttachmentStore &&
        filename == other.filename &&
        attachableType == other.attachableType &&
        attachableId == other.attachableId &&
        title == other.title &&
        notes == other.notes;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, filename.hashCode);
    _$hash = $jc(_$hash, attachableType.hashCode);
    _$hash = $jc(_$hash, attachableId.hashCode);
    _$hash = $jc(_$hash, title.hashCode);
    _$hash = $jc(_$hash, notes.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'AttachmentStore')
          ..add('filename', filename)
          ..add('attachableType', attachableType)
          ..add('attachableId', attachableId)
          ..add('title', title)
          ..add('notes', notes))
        .toString();
  }
}

class AttachmentStoreBuilder
    implements Builder<AttachmentStore, AttachmentStoreBuilder> {
  _$AttachmentStore? _$v;

  String? _filename;
  String? get filename => _$this._filename;
  set filename(String? filename) => _$this._filename = filename;

  AttachableType? _attachableType;
  AttachableType? get attachableType => _$this._attachableType;
  set attachableType(AttachableType? attachableType) =>
      _$this._attachableType = attachableType;

  String? _attachableId;
  String? get attachableId => _$this._attachableId;
  set attachableId(String? attachableId) => _$this._attachableId = attachableId;

  String? _title;
  String? get title => _$this._title;
  set title(String? title) => _$this._title = title;

  String? _notes;
  String? get notes => _$this._notes;
  set notes(String? notes) => _$this._notes = notes;

  AttachmentStoreBuilder() {
    AttachmentStore._defaults(this);
  }

  AttachmentStoreBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _filename = $v.filename;
      _attachableType = $v.attachableType;
      _attachableId = $v.attachableId;
      _title = $v.title;
      _notes = $v.notes;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(AttachmentStore other) {
    _$v = other as _$AttachmentStore;
  }

  @override
  void update(void Function(AttachmentStoreBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  AttachmentStore build() => _build();

  _$AttachmentStore _build() {
    final _$result = _$v ??
        _$AttachmentStore._(
          filename: BuiltValueNullFieldError.checkNotNull(
              filename, r'AttachmentStore', 'filename'),
          attachableType: BuiltValueNullFieldError.checkNotNull(
              attachableType, r'AttachmentStore', 'attachableType'),
          attachableId: BuiltValueNullFieldError.checkNotNull(
              attachableId, r'AttachmentStore', 'attachableId'),
          title: title,
          notes: notes,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
