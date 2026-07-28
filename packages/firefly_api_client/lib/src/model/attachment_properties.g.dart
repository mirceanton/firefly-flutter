// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'attachment_properties.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$AttachmentProperties extends AttachmentProperties {
  @override
  final DateTime? createdAt;
  @override
  final DateTime? updatedAt;
  @override
  final AttachableType? attachableType;
  @override
  final String? attachableId;
  @override
  final String? hash;
  @override
  final String? filename;
  @override
  final String? downloadUrl;
  @override
  final String? uploadUrl;
  @override
  final String? title;
  @override
  final String? notes;
  @override
  final String? mime;
  @override
  final int? size;

  factory _$AttachmentProperties(
          [void Function(AttachmentPropertiesBuilder)? updates]) =>
      (AttachmentPropertiesBuilder()..update(updates))._build();

  _$AttachmentProperties._(
      {this.createdAt,
      this.updatedAt,
      this.attachableType,
      this.attachableId,
      this.hash,
      this.filename,
      this.downloadUrl,
      this.uploadUrl,
      this.title,
      this.notes,
      this.mime,
      this.size})
      : super._();
  @override
  AttachmentProperties rebuild(
          void Function(AttachmentPropertiesBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  AttachmentPropertiesBuilder toBuilder() =>
      AttachmentPropertiesBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is AttachmentProperties &&
        createdAt == other.createdAt &&
        updatedAt == other.updatedAt &&
        attachableType == other.attachableType &&
        attachableId == other.attachableId &&
        hash == other.hash &&
        filename == other.filename &&
        downloadUrl == other.downloadUrl &&
        uploadUrl == other.uploadUrl &&
        title == other.title &&
        notes == other.notes &&
        mime == other.mime &&
        size == other.size;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, createdAt.hashCode);
    _$hash = $jc(_$hash, updatedAt.hashCode);
    _$hash = $jc(_$hash, attachableType.hashCode);
    _$hash = $jc(_$hash, attachableId.hashCode);
    _$hash = $jc(_$hash, hash.hashCode);
    _$hash = $jc(_$hash, filename.hashCode);
    _$hash = $jc(_$hash, downloadUrl.hashCode);
    _$hash = $jc(_$hash, uploadUrl.hashCode);
    _$hash = $jc(_$hash, title.hashCode);
    _$hash = $jc(_$hash, notes.hashCode);
    _$hash = $jc(_$hash, mime.hashCode);
    _$hash = $jc(_$hash, size.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'AttachmentProperties')
          ..add('createdAt', createdAt)
          ..add('updatedAt', updatedAt)
          ..add('attachableType', attachableType)
          ..add('attachableId', attachableId)
          ..add('hash', hash)
          ..add('filename', filename)
          ..add('downloadUrl', downloadUrl)
          ..add('uploadUrl', uploadUrl)
          ..add('title', title)
          ..add('notes', notes)
          ..add('mime', mime)
          ..add('size', size))
        .toString();
  }
}

class AttachmentPropertiesBuilder
    implements Builder<AttachmentProperties, AttachmentPropertiesBuilder> {
  _$AttachmentProperties? _$v;

  DateTime? _createdAt;
  DateTime? get createdAt => _$this._createdAt;
  set createdAt(DateTime? createdAt) => _$this._createdAt = createdAt;

  DateTime? _updatedAt;
  DateTime? get updatedAt => _$this._updatedAt;
  set updatedAt(DateTime? updatedAt) => _$this._updatedAt = updatedAt;

  AttachableType? _attachableType;
  AttachableType? get attachableType => _$this._attachableType;
  set attachableType(AttachableType? attachableType) =>
      _$this._attachableType = attachableType;

  String? _attachableId;
  String? get attachableId => _$this._attachableId;
  set attachableId(String? attachableId) => _$this._attachableId = attachableId;

  String? _hash;
  String? get hash => _$this._hash;
  set hash(String? hash) => _$this._hash = hash;

  String? _filename;
  String? get filename => _$this._filename;
  set filename(String? filename) => _$this._filename = filename;

  String? _downloadUrl;
  String? get downloadUrl => _$this._downloadUrl;
  set downloadUrl(String? downloadUrl) => _$this._downloadUrl = downloadUrl;

  String? _uploadUrl;
  String? get uploadUrl => _$this._uploadUrl;
  set uploadUrl(String? uploadUrl) => _$this._uploadUrl = uploadUrl;

  String? _title;
  String? get title => _$this._title;
  set title(String? title) => _$this._title = title;

  String? _notes;
  String? get notes => _$this._notes;
  set notes(String? notes) => _$this._notes = notes;

  String? _mime;
  String? get mime => _$this._mime;
  set mime(String? mime) => _$this._mime = mime;

  int? _size;
  int? get size => _$this._size;
  set size(int? size) => _$this._size = size;

  AttachmentPropertiesBuilder() {
    AttachmentProperties._defaults(this);
  }

  AttachmentPropertiesBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _createdAt = $v.createdAt;
      _updatedAt = $v.updatedAt;
      _attachableType = $v.attachableType;
      _attachableId = $v.attachableId;
      _hash = $v.hash;
      _filename = $v.filename;
      _downloadUrl = $v.downloadUrl;
      _uploadUrl = $v.uploadUrl;
      _title = $v.title;
      _notes = $v.notes;
      _mime = $v.mime;
      _size = $v.size;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(AttachmentProperties other) {
    _$v = other as _$AttachmentProperties;
  }

  @override
  void update(void Function(AttachmentPropertiesBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  AttachmentProperties build() => _build();

  _$AttachmentProperties _build() {
    final _$result = _$v ??
        _$AttachmentProperties._(
          createdAt: createdAt,
          updatedAt: updatedAt,
          attachableType: attachableType,
          attachableId: attachableId,
          hash: hash,
          filename: filename,
          downloadUrl: downloadUrl,
          uploadUrl: uploadUrl,
          title: title,
          notes: notes,
          mime: mime,
          size: size,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
