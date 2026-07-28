// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transaction_store.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$TransactionStore extends TransactionStore {
  @override
  final bool? errorIfDuplicateHash;
  @override
  final bool? applyRules;
  @override
  final bool? fireWebhooks;
  @override
  final String? groupTitle;
  @override
  final BuiltList<TransactionSplitStore> transactions;

  factory _$TransactionStore(
          [void Function(TransactionStoreBuilder)? updates]) =>
      (TransactionStoreBuilder()..update(updates))._build();

  _$TransactionStore._(
      {this.errorIfDuplicateHash,
      this.applyRules,
      this.fireWebhooks,
      this.groupTitle,
      required this.transactions})
      : super._();
  @override
  TransactionStore rebuild(void Function(TransactionStoreBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  TransactionStoreBuilder toBuilder() =>
      TransactionStoreBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is TransactionStore &&
        errorIfDuplicateHash == other.errorIfDuplicateHash &&
        applyRules == other.applyRules &&
        fireWebhooks == other.fireWebhooks &&
        groupTitle == other.groupTitle &&
        transactions == other.transactions;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, errorIfDuplicateHash.hashCode);
    _$hash = $jc(_$hash, applyRules.hashCode);
    _$hash = $jc(_$hash, fireWebhooks.hashCode);
    _$hash = $jc(_$hash, groupTitle.hashCode);
    _$hash = $jc(_$hash, transactions.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'TransactionStore')
          ..add('errorIfDuplicateHash', errorIfDuplicateHash)
          ..add('applyRules', applyRules)
          ..add('fireWebhooks', fireWebhooks)
          ..add('groupTitle', groupTitle)
          ..add('transactions', transactions))
        .toString();
  }
}

class TransactionStoreBuilder
    implements Builder<TransactionStore, TransactionStoreBuilder> {
  _$TransactionStore? _$v;

  bool? _errorIfDuplicateHash;
  bool? get errorIfDuplicateHash => _$this._errorIfDuplicateHash;
  set errorIfDuplicateHash(bool? errorIfDuplicateHash) =>
      _$this._errorIfDuplicateHash = errorIfDuplicateHash;

  bool? _applyRules;
  bool? get applyRules => _$this._applyRules;
  set applyRules(bool? applyRules) => _$this._applyRules = applyRules;

  bool? _fireWebhooks;
  bool? get fireWebhooks => _$this._fireWebhooks;
  set fireWebhooks(bool? fireWebhooks) => _$this._fireWebhooks = fireWebhooks;

  String? _groupTitle;
  String? get groupTitle => _$this._groupTitle;
  set groupTitle(String? groupTitle) => _$this._groupTitle = groupTitle;

  ListBuilder<TransactionSplitStore>? _transactions;
  ListBuilder<TransactionSplitStore> get transactions =>
      _$this._transactions ??= ListBuilder<TransactionSplitStore>();
  set transactions(ListBuilder<TransactionSplitStore>? transactions) =>
      _$this._transactions = transactions;

  TransactionStoreBuilder() {
    TransactionStore._defaults(this);
  }

  TransactionStoreBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _errorIfDuplicateHash = $v.errorIfDuplicateHash;
      _applyRules = $v.applyRules;
      _fireWebhooks = $v.fireWebhooks;
      _groupTitle = $v.groupTitle;
      _transactions = $v.transactions.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(TransactionStore other) {
    _$v = other as _$TransactionStore;
  }

  @override
  void update(void Function(TransactionStoreBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  TransactionStore build() => _build();

  _$TransactionStore _build() {
    _$TransactionStore _$result;
    try {
      _$result = _$v ??
          _$TransactionStore._(
            errorIfDuplicateHash: errorIfDuplicateHash,
            applyRules: applyRules,
            fireWebhooks: fireWebhooks,
            groupTitle: groupTitle,
            transactions: transactions.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'transactions';
        transactions.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'TransactionStore', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
