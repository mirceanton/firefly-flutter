// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'recurrence_transaction_update.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$RecurrenceTransactionUpdate extends RecurrenceTransactionUpdate {
  @override
  final String id;
  @override
  final String? description;
  @override
  final String? amount;
  @override
  final String? foreignAmount;
  @override
  final String? currencyId;
  @override
  final String? currencyCode;
  @override
  final String? foreignCurrencyId;
  @override
  final String? budgetId;
  @override
  final String? categoryId;
  @override
  final String? sourceId;
  @override
  final String? destinationId;
  @override
  final BuiltList<String>? tags;
  @override
  final String? piggyBankId;
  @override
  final String? billId;

  factory _$RecurrenceTransactionUpdate(
          [void Function(RecurrenceTransactionUpdateBuilder)? updates]) =>
      (RecurrenceTransactionUpdateBuilder()..update(updates))._build();

  _$RecurrenceTransactionUpdate._(
      {required this.id,
      this.description,
      this.amount,
      this.foreignAmount,
      this.currencyId,
      this.currencyCode,
      this.foreignCurrencyId,
      this.budgetId,
      this.categoryId,
      this.sourceId,
      this.destinationId,
      this.tags,
      this.piggyBankId,
      this.billId})
      : super._();
  @override
  RecurrenceTransactionUpdate rebuild(
          void Function(RecurrenceTransactionUpdateBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  RecurrenceTransactionUpdateBuilder toBuilder() =>
      RecurrenceTransactionUpdateBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is RecurrenceTransactionUpdate &&
        id == other.id &&
        description == other.description &&
        amount == other.amount &&
        foreignAmount == other.foreignAmount &&
        currencyId == other.currencyId &&
        currencyCode == other.currencyCode &&
        foreignCurrencyId == other.foreignCurrencyId &&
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
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, description.hashCode);
    _$hash = $jc(_$hash, amount.hashCode);
    _$hash = $jc(_$hash, foreignAmount.hashCode);
    _$hash = $jc(_$hash, currencyId.hashCode);
    _$hash = $jc(_$hash, currencyCode.hashCode);
    _$hash = $jc(_$hash, foreignCurrencyId.hashCode);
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
    return (newBuiltValueToStringHelper(r'RecurrenceTransactionUpdate')
          ..add('id', id)
          ..add('description', description)
          ..add('amount', amount)
          ..add('foreignAmount', foreignAmount)
          ..add('currencyId', currencyId)
          ..add('currencyCode', currencyCode)
          ..add('foreignCurrencyId', foreignCurrencyId)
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

class RecurrenceTransactionUpdateBuilder
    implements
        Builder<RecurrenceTransactionUpdate,
            RecurrenceTransactionUpdateBuilder> {
  _$RecurrenceTransactionUpdate? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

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

  RecurrenceTransactionUpdateBuilder() {
    RecurrenceTransactionUpdate._defaults(this);
  }

  RecurrenceTransactionUpdateBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _description = $v.description;
      _amount = $v.amount;
      _foreignAmount = $v.foreignAmount;
      _currencyId = $v.currencyId;
      _currencyCode = $v.currencyCode;
      _foreignCurrencyId = $v.foreignCurrencyId;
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
  void replace(RecurrenceTransactionUpdate other) {
    _$v = other as _$RecurrenceTransactionUpdate;
  }

  @override
  void update(void Function(RecurrenceTransactionUpdateBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  RecurrenceTransactionUpdate build() => _build();

  _$RecurrenceTransactionUpdate _build() {
    _$RecurrenceTransactionUpdate _$result;
    try {
      _$result = _$v ??
          _$RecurrenceTransactionUpdate._(
            id: BuiltValueNullFieldError.checkNotNull(
                id, r'RecurrenceTransactionUpdate', 'id'),
            description: description,
            amount: amount,
            foreignAmount: foreignAmount,
            currencyId: currencyId,
            currencyCode: currencyCode,
            foreignCurrencyId: foreignCurrencyId,
            budgetId: budgetId,
            categoryId: categoryId,
            sourceId: sourceId,
            destinationId: destinationId,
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
            r'RecurrenceTransactionUpdate', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
