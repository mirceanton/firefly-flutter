// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transaction_update.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$TransactionUpdate extends TransactionUpdate {
  @override
  final bool? applyRules;
  @override
  final bool? fireWebhooks;
  @override
  final String? groupTitle;
  @override
  final BuiltList<TransactionSplitUpdate>? transactions;

  factory _$TransactionUpdate(
          [void Function(TransactionUpdateBuilder)? updates]) =>
      (TransactionUpdateBuilder()..update(updates))._build();

  _$TransactionUpdate._(
      {this.applyRules, this.fireWebhooks, this.groupTitle, this.transactions})
      : super._();
  @override
  TransactionUpdate rebuild(void Function(TransactionUpdateBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  TransactionUpdateBuilder toBuilder() =>
      TransactionUpdateBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is TransactionUpdate &&
        applyRules == other.applyRules &&
        fireWebhooks == other.fireWebhooks &&
        groupTitle == other.groupTitle &&
        transactions == other.transactions;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, applyRules.hashCode);
    _$hash = $jc(_$hash, fireWebhooks.hashCode);
    _$hash = $jc(_$hash, groupTitle.hashCode);
    _$hash = $jc(_$hash, transactions.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'TransactionUpdate')
          ..add('applyRules', applyRules)
          ..add('fireWebhooks', fireWebhooks)
          ..add('groupTitle', groupTitle)
          ..add('transactions', transactions))
        .toString();
  }
}

class TransactionUpdateBuilder
    implements Builder<TransactionUpdate, TransactionUpdateBuilder> {
  _$TransactionUpdate? _$v;

  bool? _applyRules;
  bool? get applyRules => _$this._applyRules;
  set applyRules(bool? applyRules) => _$this._applyRules = applyRules;

  bool? _fireWebhooks;
  bool? get fireWebhooks => _$this._fireWebhooks;
  set fireWebhooks(bool? fireWebhooks) => _$this._fireWebhooks = fireWebhooks;

  String? _groupTitle;
  String? get groupTitle => _$this._groupTitle;
  set groupTitle(String? groupTitle) => _$this._groupTitle = groupTitle;

  ListBuilder<TransactionSplitUpdate>? _transactions;
  ListBuilder<TransactionSplitUpdate> get transactions =>
      _$this._transactions ??= ListBuilder<TransactionSplitUpdate>();
  set transactions(ListBuilder<TransactionSplitUpdate>? transactions) =>
      _$this._transactions = transactions;

  TransactionUpdateBuilder() {
    TransactionUpdate._defaults(this);
  }

  TransactionUpdateBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _applyRules = $v.applyRules;
      _fireWebhooks = $v.fireWebhooks;
      _groupTitle = $v.groupTitle;
      _transactions = $v.transactions?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(TransactionUpdate other) {
    _$v = other as _$TransactionUpdate;
  }

  @override
  void update(void Function(TransactionUpdateBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  TransactionUpdate build() => _build();

  _$TransactionUpdate _build() {
    _$TransactionUpdate _$result;
    try {
      _$result = _$v ??
          _$TransactionUpdate._(
            applyRules: applyRules,
            fireWebhooks: fireWebhooks,
            groupTitle: groupTitle,
            transactions: _transactions?.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'transactions';
        _transactions?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'TransactionUpdate', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
