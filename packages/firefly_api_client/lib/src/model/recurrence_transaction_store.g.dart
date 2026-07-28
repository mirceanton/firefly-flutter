// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'recurrence_transaction_store.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$RecurrenceTransactionStore extends RecurrenceTransactionStore {
  @override
  final String description;
  @override
  final String amount;
  @override
  final String? foreignAmount;
  @override
  final String? currencyId;
  @override
  final String? currencyCode;
  @override
  final String? foreignCurrencyId;
  @override
  final String? foreignCurrencyCode;
  @override
  final String? budgetId;
  @override
  final String? categoryId;
  @override
  final String sourceId;
  @override
  final String destinationId;
  @override
  final BuiltList<String>? tags;
  @override
  final String? piggyBankId;
  @override
  final String? billId;

  factory _$RecurrenceTransactionStore(
          [void Function(RecurrenceTransactionStoreBuilder)? updates]) =>
      (RecurrenceTransactionStoreBuilder()..update(updates))._build();

  _$RecurrenceTransactionStore._(
      {required this.description,
      required this.amount,
      this.foreignAmount,
      this.currencyId,
      this.currencyCode,
      this.foreignCurrencyId,
      this.foreignCurrencyCode,
      this.budgetId,
      this.categoryId,
      required this.sourceId,
      required this.destinationId,
      this.tags,
      this.piggyBankId,
      this.billId})
      : super._();
  @override
  RecurrenceTransactionStore rebuild(
          void Function(RecurrenceTransactionStoreBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  RecurrenceTransactionStoreBuilder toBuilder() =>
      RecurrenceTransactionStoreBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is RecurrenceTransactionStore &&
        description == other.description &&
        amount == other.amount &&
        foreignAmount == other.foreignAmount &&
        currencyId == other.currencyId &&
        currencyCode == other.currencyCode &&
        foreignCurrencyId == other.foreignCurrencyId &&
        foreignCurrencyCode == other.foreignCurrencyCode &&
        budgetId == other.budgetId &&
        categoryId == other.categoryId &&
        sourceId == other.sourceId &&
        destinationId == other.destinationId &&
        tags == other.tags &&
        piggyBankId == other.piggyBankId &&
        billId == other.billId;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, description.hashCode);
    _$hash = $jc(_$hash, amount.hashCode);
    _$hash = $jc(_$hash, foreignAmount.hashCode);
    _$hash = $jc(_$hash, currencyId.hashCode);
    _$hash = $jc(_$hash, currencyCode.hashCode);
    _$hash = $jc(_$hash, foreignCurrencyId.hashCode);
    _$hash = $jc(_$hash, foreignCurrencyCode.hashCode);
    _$hash = $jc(_$hash, budgetId.hashCode);
    _$hash = $jc(_$hash, categoryId.hashCode);
    _$hash = $jc(_$hash, sourceId.hashCode);
    _$hash = $jc(_$hash, destinationId.hashCode);
    _$hash = $jc(_$hash, tags.hashCode);
    _$hash = $jc(_$hash, piggyBankId.hashCode);
    _$hash = $jc(_$hash, billId.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'RecurrenceTransactionStore')
          ..add('description', description)
          ..add('amount', amount)
          ..add('foreignAmount', foreignAmount)
          ..add('currencyId', currencyId)
          ..add('currencyCode', currencyCode)
          ..add('foreignCurrencyId', foreignCurrencyId)
          ..add('foreignCurrencyCode', foreignCurrencyCode)
          ..add('budgetId', budgetId)
          ..add('categoryId', categoryId)
          ..add('sourceId', sourceId)
          ..add('destinationId', destinationId)
          ..add('tags', tags)
          ..add('piggyBankId', piggyBankId)
          ..add('billId', billId))
        .toString();
  }
}

class RecurrenceTransactionStoreBuilder
    implements
        Builder<RecurrenceTransactionStore, RecurrenceTransactionStoreBuilder> {
  _$RecurrenceTransactionStore? _$v;

  String? _description;
  String? get description => _$this._description;
  set description(String? description) => _$this._description = description;

  String? _amount;
  String? get amount => _$this._amount;
  set amount(String? amount) => _$this._amount = amount;

  String? _foreignAmount;
  String? get foreignAmount => _$this._foreignAmount;
  set foreignAmount(String? foreignAmount) =>
      _$this._foreignAmount = foreignAmount;

  String? _currencyId;
  String? get currencyId => _$this._currencyId;
  set currencyId(String? currencyId) => _$this._currencyId = currencyId;

  String? _currencyCode;
  String? get currencyCode => _$this._currencyCode;
  set currencyCode(String? currencyCode) => _$this._currencyCode = currencyCode;

  String? _foreignCurrencyId;
  String? get foreignCurrencyId => _$this._foreignCurrencyId;
  set foreignCurrencyId(String? foreignCurrencyId) =>
      _$this._foreignCurrencyId = foreignCurrencyId;

  String? _foreignCurrencyCode;
  String? get foreignCurrencyCode => _$this._foreignCurrencyCode;
  set foreignCurrencyCode(String? foreignCurrencyCode) =>
      _$this._foreignCurrencyCode = foreignCurrencyCode;

  String? _budgetId;
  String? get budgetId => _$this._budgetId;
  set budgetId(String? budgetId) => _$this._budgetId = budgetId;

  String? _categoryId;
  String? get categoryId => _$this._categoryId;
  set categoryId(String? categoryId) => _$this._categoryId = categoryId;

  String? _sourceId;
  String? get sourceId => _$this._sourceId;
  set sourceId(String? sourceId) => _$this._sourceId = sourceId;

  String? _destinationId;
  String? get destinationId => _$this._destinationId;
  set destinationId(String? destinationId) =>
      _$this._destinationId = destinationId;

  ListBuilder<String>? _tags;
  ListBuilder<String> get tags => _$this._tags ??= ListBuilder<String>();
  set tags(ListBuilder<String>? tags) => _$this._tags = tags;

  String? _piggyBankId;
  String? get piggyBankId => _$this._piggyBankId;
  set piggyBankId(String? piggyBankId) => _$this._piggyBankId = piggyBankId;

  String? _billId;
  String? get billId => _$this._billId;
  set billId(String? billId) => _$this._billId = billId;

  RecurrenceTransactionStoreBuilder() {
    RecurrenceTransactionStore._defaults(this);
  }

  RecurrenceTransactionStoreBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _description = $v.description;
      _amount = $v.amount;
      _foreignAmount = $v.foreignAmount;
      _currencyId = $v.currencyId;
      _currencyCode = $v.currencyCode;
      _foreignCurrencyId = $v.foreignCurrencyId;
      _foreignCurrencyCode = $v.foreignCurrencyCode;
      _budgetId = $v.budgetId;
      _categoryId = $v.categoryId;
      _sourceId = $v.sourceId;
      _destinationId = $v.destinationId;
      _tags = $v.tags?.toBuilder();
      _piggyBankId = $v.piggyBankId;
      _billId = $v.billId;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(RecurrenceTransactionStore other) {
    _$v = other as _$RecurrenceTransactionStore;
  }

  @override
  void update(void Function(RecurrenceTransactionStoreBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  RecurrenceTransactionStore build() => _build();

  _$RecurrenceTransactionStore _build() {
    _$RecurrenceTransactionStore _$result;
    try {
      _$result = _$v ??
          _$RecurrenceTransactionStore._(
            description: BuiltValueNullFieldError.checkNotNull(
                description, r'RecurrenceTransactionStore', 'description'),
            amount: BuiltValueNullFieldError.checkNotNull(
                amount, r'RecurrenceTransactionStore', 'amount'),
            foreignAmount: foreignAmount,
            currencyId: currencyId,
            currencyCode: currencyCode,
            foreignCurrencyId: foreignCurrencyId,
            foreignCurrencyCode: foreignCurrencyCode,
            budgetId: budgetId,
            categoryId: categoryId,
            sourceId: BuiltValueNullFieldError.checkNotNull(
                sourceId, r'RecurrenceTransactionStore', 'sourceId'),
            destinationId: BuiltValueNullFieldError.checkNotNull(
                destinationId, r'RecurrenceTransactionStore', 'destinationId'),
            tags: _tags?.build(),
            piggyBankId: piggyBankId,
            billId: billId,
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'tags';
        _tags?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'RecurrenceTransactionStore', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
