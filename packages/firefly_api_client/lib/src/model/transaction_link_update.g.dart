// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transaction_link_update.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$TransactionLinkUpdate extends TransactionLinkUpdate {
  @override
  final String? linkTypeId;
  @override
  final String? linkTypeName;
  @override
  final String? inwardId;
  @override
  final String? outwardId;
  @override
  final String? notes;

  factory _$TransactionLinkUpdate(
          [void Function(TransactionLinkUpdateBuilder)? updates]) =>
      (TransactionLinkUpdateBuilder()..update(updates))._build();

  _$TransactionLinkUpdate._(
      {this.linkTypeId,
      this.linkTypeName,
      this.inwardId,
      this.outwardId,
      this.notes})
      : super._();
  @override
  TransactionLinkUpdate rebuild(
          void Function(TransactionLinkUpdateBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  TransactionLinkUpdateBuilder toBuilder() =>
      TransactionLinkUpdateBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is TransactionLinkUpdate &&
        linkTypeId == other.linkTypeId &&
        linkTypeName == other.linkTypeName &&
        inwardId == other.inwardId &&
        outwardId == other.outwardId &&
        notes == other.notes;
  }

  @override
  int get hashCode {
    var _$hash = 0;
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
    return (newBuiltValueToStringHelper(r'TransactionLinkUpdate')
          ..add('linkTypeId', linkTypeId)
          ..add('linkTypeName', linkTypeName)
          ..add('inwardId', inwardId)
          ..add('outwardId', outwardId)
          ..add('notes', notes))
        .toString();
  }
}

class TransactionLinkUpdateBuilder
    implements Builder<TransactionLinkUpdate, TransactionLinkUpdateBuilder> {
  _$TransactionLinkUpdate? _$v;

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

  TransactionLinkUpdateBuilder() {
    TransactionLinkUpdate._defaults(this);
  }

  TransactionLinkUpdateBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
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
  void replace(TransactionLinkUpdate other) {
    _$v = other as _$TransactionLinkUpdate;
  }

  @override
  void update(void Function(TransactionLinkUpdateBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  TransactionLinkUpdate build() => _build();

  _$TransactionLinkUpdate _build() {
    final _$result = _$v ??
        _$TransactionLinkUpdate._(
          linkTypeId: linkTypeId,
          linkTypeName: linkTypeName,
          inwardId: inwardId,
          outwardId: outwardId,
          notes: notes,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
