// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transaction_link.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$TransactionLink extends TransactionLink {
  @override
  final DateTime? createdAt;
  @override
  final DateTime? updatedAt;
  @override
  final String linkTypeId;
  @override
  final String? linkTypeName;
  @override
  final String inwardId;
  @override
  final String outwardId;
  @override
  final String? notes;

  factory _$TransactionLink([void Function(TransactionLinkBuilder)? updates]) =>
      (TransactionLinkBuilder()..update(updates))._build();

  _$TransactionLink._(
      {this.createdAt,
      this.updatedAt,
      required this.linkTypeId,
      this.linkTypeName,
      required this.inwardId,
      required this.outwardId,
      this.notes})
      : super._();
  @override
  TransactionLink rebuild(void Function(TransactionLinkBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  TransactionLinkBuilder toBuilder() => TransactionLinkBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is TransactionLink &&
        createdAt == other.createdAt &&
        updatedAt == other.updatedAt &&
        linkTypeId == other.linkTypeId &&
        linkTypeName == other.linkTypeName &&
        inwardId == other.inwardId &&
        outwardId == other.outwardId &&
        notes == other.notes;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, createdAt.hashCode);
    _$hash = $jc(_$hash, updatedAt.hashCode);
    _$hash = $jc(_$hash, linkTypeId.hashCode);
    _$hash = $jc(_$hash, linkTypeName.hashCode);
    _$hash = $jc(_$hash, inwardId.hashCode);
    _$hash = $jc(_$hash, outwardId.hashCode);
    _$hash = $jc(_$hash, notes.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'TransactionLink')
          ..add('createdAt', createdAt)
          ..add('updatedAt', updatedAt)
          ..add('linkTypeId', linkTypeId)
          ..add('linkTypeName', linkTypeName)
          ..add('inwardId', inwardId)
          ..add('outwardId', outwardId)
          ..add('notes', notes))
        .toString();
  }
}

class TransactionLinkBuilder
    implements Builder<TransactionLink, TransactionLinkBuilder> {
  _$TransactionLink? _$v;

  DateTime? _createdAt;
  DateTime? get createdAt => _$this._createdAt;
  set createdAt(DateTime? createdAt) => _$this._createdAt = createdAt;

  DateTime? _updatedAt;
  DateTime? get updatedAt => _$this._updatedAt;
  set updatedAt(DateTime? updatedAt) => _$this._updatedAt = updatedAt;

  String? _linkTypeId;
  String? get linkTypeId => _$this._linkTypeId;
  set linkTypeId(String? linkTypeId) => _$this._linkTypeId = linkTypeId;

  String? _linkTypeName;
  String? get linkTypeName => _$this._linkTypeName;
  set linkTypeName(String? linkTypeName) => _$this._linkTypeName = linkTypeName;

  String? _inwardId;
  String? get inwardId => _$this._inwardId;
  set inwardId(String? inwardId) => _$this._inwardId = inwardId;

  String? _outwardId;
  String? get outwardId => _$this._outwardId;
  set outwardId(String? outwardId) => _$this._outwardId = outwardId;

  String? _notes;
  String? get notes => _$this._notes;
  set notes(String? notes) => _$this._notes = notes;

  TransactionLinkBuilder() {
    TransactionLink._defaults(this);
  }

  TransactionLinkBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _createdAt = $v.createdAt;
      _updatedAt = $v.updatedAt;
      _linkTypeId = $v.linkTypeId;
      _linkTypeName = $v.linkTypeName;
      _inwardId = $v.inwardId;
      _outwardId = $v.outwardId;
      _notes = $v.notes;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(TransactionLink other) {
    _$v = other as _$TransactionLink;
  }

  @override
  void update(void Function(TransactionLinkBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  TransactionLink build() => _build();

  _$TransactionLink _build() {
    final _$result = _$v ??
        _$TransactionLink._(
          createdAt: createdAt,
          updatedAt: updatedAt,
          linkTypeId: BuiltValueNullFieldError.checkNotNull(
              linkTypeId, r'TransactionLink', 'linkTypeId'),
          linkTypeName: linkTypeName,
          inwardId: BuiltValueNullFieldError.checkNotNull(
              inwardId, r'TransactionLink', 'inwardId'),
          outwardId: BuiltValueNullFieldError.checkNotNull(
              outwardId, r'TransactionLink', 'outwardId'),
          notes: notes,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
