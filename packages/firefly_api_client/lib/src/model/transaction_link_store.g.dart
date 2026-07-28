// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transaction_link_store.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$TransactionLinkStore extends TransactionLinkStore {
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

  factory _$TransactionLinkStore(
          [void Function(TransactionLinkStoreBuilder)? updates]) =>
      (TransactionLinkStoreBuilder()..update(updates))._build();

  _$TransactionLinkStore._(
      {required this.linkTypeId,
      this.linkTypeName,
      required this.inwardId,
      required this.outwardId,
      this.notes})
      : super._();
  @override
  TransactionLinkStore rebuild(
          void Function(TransactionLinkStoreBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  TransactionLinkStoreBuilder toBuilder() =>
      TransactionLinkStoreBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is TransactionLinkStore &&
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
    return (newBuiltValueToStringHelper(r'TransactionLinkStore')
          ..add('linkTypeId', linkTypeId)
          ..add('linkTypeName', linkTypeName)
          ..add('inwardId', inwardId)
          ..add('outwardId', outwardId)
          ..add('notes', notes))
        .toString();
  }
}

class TransactionLinkStoreBuilder
    implements Builder<TransactionLinkStore, TransactionLinkStoreBuilder> {
  _$TransactionLinkStore? _$v;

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

  TransactionLinkStoreBuilder() {
    TransactionLinkStore._defaults(this);
  }

  TransactionLinkStoreBuilder get _$this {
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
  void replace(TransactionLinkStore other) {
    _$v = other as _$TransactionLinkStore;
  }

  @override
  void update(void Function(TransactionLinkStoreBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  TransactionLinkStore build() => _build();

  _$TransactionLinkStore _build() {
    final _$result = _$v ??
        _$TransactionLinkStore._(
          linkTypeId: BuiltValueNullFieldError.checkNotNull(
              linkTypeId, r'TransactionLinkStore', 'linkTypeId'),
          linkTypeName: linkTypeName,
          inwardId: BuiltValueNullFieldError.checkNotNull(
              inwardId, r'TransactionLinkStore', 'inwardId'),
          outwardId: BuiltValueNullFieldError.checkNotNull(
              outwardId, r'TransactionLinkStore', 'outwardId'),
          notes: notes,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
