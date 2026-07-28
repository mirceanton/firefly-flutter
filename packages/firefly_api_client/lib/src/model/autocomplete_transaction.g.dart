// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'autocomplete_transaction.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$AutocompleteTransaction extends AutocompleteTransaction {
  @override
  final String id;
  @override
  final String? transactionGroupId;
  @override
  final String name;
  @override
  final String description;

  factory _$AutocompleteTransaction(
          [void Function(AutocompleteTransactionBuilder)? updates]) =>
      (AutocompleteTransactionBuilder()..update(updates))._build();

  _$AutocompleteTransaction._(
      {required this.id,
      this.transactionGroupId,
      required this.name,
      required this.description})
      : super._();
  @override
  AutocompleteTransaction rebuild(
          void Function(AutocompleteTransactionBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  AutocompleteTransactionBuilder toBuilder() =>
      AutocompleteTransactionBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is AutocompleteTransaction &&
        id == other.id &&
        transactionGroupId == other.transactionGroupId &&
        name == other.name &&
        description == other.description;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, transactionGroupId.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, description.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'AutocompleteTransaction')
          ..add('id', id)
          ..add('transactionGroupId', transactionGroupId)
          ..add('name', name)
          ..add('description', description))
        .toString();
  }
}

class AutocompleteTransactionBuilder
    implements
        Builder<AutocompleteTransaction, AutocompleteTransactionBuilder> {
  _$AutocompleteTransaction? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _transactionGroupId;
  String? get transactionGroupId => _$this._transactionGroupId;
  set transactionGroupId(String? transactionGroupId) =>
      _$this._transactionGroupId = transactionGroupId;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  String? _description;
  String? get description => _$this._description;
  set description(String? description) => _$this._description = description;

  AutocompleteTransactionBuilder() {
    AutocompleteTransaction._defaults(this);
  }

  AutocompleteTransactionBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _transactionGroupId = $v.transactionGroupId;
      _name = $v.name;
      _description = $v.description;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(AutocompleteTransaction other) {
    _$v = other as _$AutocompleteTransaction;
  }

  @override
  void update(void Function(AutocompleteTransactionBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  AutocompleteTransaction build() => _build();

  _$AutocompleteTransaction _build() {
    final _$result = _$v ??
        _$AutocompleteTransaction._(
          id: BuiltValueNullFieldError.checkNotNull(
              id, r'AutocompleteTransaction', 'id'),
          transactionGroupId: transactionGroupId,
          name: BuiltValueNullFieldError.checkNotNull(
              name, r'AutocompleteTransaction', 'name'),
          description: BuiltValueNullFieldError.checkNotNull(
              description, r'AutocompleteTransaction', 'description'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
