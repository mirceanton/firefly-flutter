// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'recurrence_transaction.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$RecurrenceTransaction extends RecurrenceTransaction {
  @override
  final String? id;
  @override
  final String description;
  @override
  final bool? objectHasCurrencySetting;
  @override
  final String? currencyId;
  @override
  final String? currencyName;
  @override
  final String? currencyCode;
  @override
  final String? currencySymbol;
  @override
  final int? currencyDecimalPlaces;
  @override
  final String? primaryCurrencyId;
  @override
  final String? primaryCurrencyName;
  @override
  final String? primaryCurrencyCode;
  @override
  final String? primaryCurrencySymbol;
  @override
  final int? primaryCurrencyDecimalPlaces;
  @override
  final String amount;
  @override
  final String? pcAmount;
  @override
  final String? foreignAmount;
  @override
  final String? pcForeignAmount;
  @override
  final String? foreignCurrencyId;
  @override
  final String? foreignCurrencyName;
  @override
  final String? foreignCurrencyCode;
  @override
  final String? foreignCurrencySymbol;
  @override
  final int? foreignCurrencyDecimalPlaces;
  @override
  final String? budgetId;
  @override
  final String? budgetName;
  @override
  final String? categoryId;
  @override
  final String? categoryName;
  @override
  final String? sourceId;
  @override
  final String? sourceName;
  @override
  final String? sourceIban;
  @override
  final AccountTypeProperty? sourceType;
  @override
  final String? destinationId;
  @override
  final String? destinationName;
  @override
  final String? destinationIban;
  @override
  final AccountTypeProperty? destinationType;
  @override
  final BuiltList<String>? tags;
  @override
  final String? piggyBankId;
  @override
  final String? piggyBankName;
  @override
  final String? subscriptionId;
  @override
  final String? subscriptionName;

  factory _$RecurrenceTransaction(
          [void Function(RecurrenceTransactionBuilder)? updates]) =>
      (RecurrenceTransactionBuilder()..update(updates))._build();

  _$RecurrenceTransaction._(
      {this.id,
      required this.description,
      this.objectHasCurrencySetting,
      this.currencyId,
      this.currencyName,
      this.currencyCode,
      this.currencySymbol,
      this.currencyDecimalPlaces,
      this.primaryCurrencyId,
      this.primaryCurrencyName,
      this.primaryCurrencyCode,
      this.primaryCurrencySymbol,
      this.primaryCurrencyDecimalPlaces,
      required this.amount,
      this.pcAmount,
      this.foreignAmount,
      this.pcForeignAmount,
      this.foreignCurrencyId,
      this.foreignCurrencyName,
      this.foreignCurrencyCode,
      this.foreignCurrencySymbol,
      this.foreignCurrencyDecimalPlaces,
      this.budgetId,
      this.budgetName,
      this.categoryId,
      this.categoryName,
      this.sourceId,
      this.sourceName,
      this.sourceIban,
      this.sourceType,
      this.destinationId,
      this.destinationName,
      this.destinationIban,
      this.destinationType,
      this.tags,
      this.piggyBankId,
      this.piggyBankName,
      this.subscriptionId,
      this.subscriptionName})
      : super._();
  @override
  RecurrenceTransaction rebuild(
          void Function(RecurrenceTransactionBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  RecurrenceTransactionBuilder toBuilder() =>
      RecurrenceTransactionBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is RecurrenceTransaction &&
        id == other.id &&
        description == other.description &&
        objectHasCurrencySetting == other.objectHasCurrencySetting &&
        currencyId == other.currencyId &&
        currencyName == other.currencyName &&
        currencyCode == other.currencyCode &&
        currencySymbol == other.currencySymbol &&
        currencyDecimalPlaces == other.currencyDecimalPlaces &&
        primaryCurrencyId == other.primaryCurrencyId &&
        primaryCurrencyName == other.primaryCurrencyName &&
        primaryCurrencyCode == other.primaryCurrencyCode &&
        primaryCurrencySymbol == other.primaryCurrencySymbol &&
        primaryCurrencyDecimalPlaces == other.primaryCurrencyDecimalPlaces &&
        amount == other.amount &&
        pcAmount == other.pcAmount &&
        foreignAmount == other.foreignAmount &&
        pcForeignAmount == other.pcForeignAmount &&
        foreignCurrencyId == other.foreignCurrencyId &&
        foreignCurrencyName == other.foreignCurrencyName &&
        foreignCurrencyCode == other.foreignCurrencyCode &&
        foreignCurrencySymbol == other.foreignCurrencySymbol &&
        foreignCurrencyDecimalPlaces == other.foreignCurrencyDecimalPlaces &&
        budgetId == other.budgetId &&
        budgetName == other.budgetName &&
        categoryId == other.categoryId &&
        categoryName == other.categoryName &&
        sourceId == other.sourceId &&
        sourceName == other.sourceName &&
        sourceIban == other.sourceIban &&
        sourceType == other.sourceType &&
        destinationId == other.destinationId &&
        destinationName == other.destinationName &&
        destinationIban == other.destinationIban &&
        destinationType == other.destinationType &&
        tags == other.tags &&
        piggyBankId == other.piggyBankId &&
        piggyBankName == other.piggyBankName &&
        subscriptionId == other.subscriptionId &&
        subscriptionName == other.subscriptionName;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, description.hashCode);
    _$hash = $jc(_$hash, objectHasCurrencySetting.hashCode);
    _$hash = $jc(_$hash, currencyId.hashCode);
    _$hash = $jc(_$hash, currencyName.hashCode);
    _$hash = $jc(_$hash, currencyCode.hashCode);
    _$hash = $jc(_$hash, currencySymbol.hashCode);
    _$hash = $jc(_$hash, currencyDecimalPlaces.hashCode);
    _$hash = $jc(_$hash, primaryCurrencyId.hashCode);
    _$hash = $jc(_$hash, primaryCurrencyName.hashCode);
    _$hash = $jc(_$hash, primaryCurrencyCode.hashCode);
    _$hash = $jc(_$hash, primaryCurrencySymbol.hashCode);
    _$hash = $jc(_$hash, primaryCurrencyDecimalPlaces.hashCode);
    _$hash = $jc(_$hash, amount.hashCode);
    _$hash = $jc(_$hash, pcAmount.hashCode);
    _$hash = $jc(_$hash, foreignAmount.hashCode);
    _$hash = $jc(_$hash, pcForeignAmount.hashCode);
    _$hash = $jc(_$hash, foreignCurrencyId.hashCode);
    _$hash = $jc(_$hash, foreignCurrencyName.hashCode);
    _$hash = $jc(_$hash, foreignCurrencyCode.hashCode);
    _$hash = $jc(_$hash, foreignCurrencySymbol.hashCode);
    _$hash = $jc(_$hash, foreignCurrencyDecimalPlaces.hashCode);
    _$hash = $jc(_$hash, budgetId.hashCode);
    _$hash = $jc(_$hash, budgetName.hashCode);
    _$hash = $jc(_$hash, categoryId.hashCode);
    _$hash = $jc(_$hash, categoryName.hashCode);
    _$hash = $jc(_$hash, sourceId.hashCode);
    _$hash = $jc(_$hash, sourceName.hashCode);
    _$hash = $jc(_$hash, sourceIban.hashCode);
    _$hash = $jc(_$hash, sourceType.hashCode);
    _$hash = $jc(_$hash, destinationId.hashCode);
    _$hash = $jc(_$hash, destinationName.hashCode);
    _$hash = $jc(_$hash, destinationIban.hashCode);
    _$hash = $jc(_$hash, destinationType.hashCode);
    _$hash = $jc(_$hash, tags.hashCode);
    _$hash = $jc(_$hash, piggyBankId.hashCode);
    _$hash = $jc(_$hash, piggyBankName.hashCode);
    _$hash = $jc(_$hash, subscriptionId.hashCode);
    _$hash = $jc(_$hash, subscriptionName.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'RecurrenceTransaction')
          ..add('id', id)
          ..add('description', description)
          ..add('objectHasCurrencySetting', objectHasCurrencySetting)
          ..add('currencyId', currencyId)
          ..add('currencyName', currencyName)
          ..add('currencyCode', currencyCode)
          ..add('currencySymbol', currencySymbol)
          ..add('currencyDecimalPlaces', currencyDecimalPlaces)
          ..add('primaryCurrencyId', primaryCurrencyId)
          ..add('primaryCurrencyName', primaryCurrencyName)
          ..add('primaryCurrencyCode', primaryCurrencyCode)
          ..add('primaryCurrencySymbol', primaryCurrencySymbol)
          ..add('primaryCurrencyDecimalPlaces', primaryCurrencyDecimalPlaces)
          ..add('amount', amount)
          ..add('pcAmount', pcAmount)
          ..add('foreignAmount', foreignAmount)
          ..add('pcForeignAmount', pcForeignAmount)
          ..add('foreignCurrencyId', foreignCurrencyId)
          ..add('foreignCurrencyName', foreignCurrencyName)
          ..add('foreignCurrencyCode', foreignCurrencyCode)
          ..add('foreignCurrencySymbol', foreignCurrencySymbol)
          ..add('foreignCurrencyDecimalPlaces', foreignCurrencyDecimalPlaces)
          ..add('budgetId', budgetId)
          ..add('budgetName', budgetName)
          ..add('categoryId', categoryId)
          ..add('categoryName', categoryName)
          ..add('sourceId', sourceId)
          ..add('sourceName', sourceName)
          ..add('sourceIban', sourceIban)
          ..add('sourceType', sourceType)
          ..add('destinationId', destinationId)
          ..add('destinationName', destinationName)
          ..add('destinationIban', destinationIban)
          ..add('destinationType', destinationType)
          ..add('tags', tags)
          ..add('piggyBankId', piggyBankId)
          ..add('piggyBankName', piggyBankName)
          ..add('subscriptionId', subscriptionId)
          ..add('subscriptionName', subscriptionName))
        .toString();
  }
}

class RecurrenceTransactionBuilder
    implements Builder<RecurrenceTransaction, RecurrenceTransactionBuilder> {
  _$RecurrenceTransaction? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _description;
  String? get description => _$this._description;
  set description(String? description) => _$this._description = description;

  bool? _objectHasCurrencySetting;
  bool? get objectHasCurrencySetting => _$this._objectHasCurrencySetting;
  set objectHasCurrencySetting(bool? objectHasCurrencySetting) =>
      _$this._objectHasCurrencySetting = objectHasCurrencySetting;

  String? _currencyId;
  String? get currencyId => _$this._currencyId;
  set currencyId(String? currencyId) => _$this._currencyId = currencyId;

  String? _currencyName;
  String? get currencyName => _$this._currencyName;
  set currencyName(String? currencyName) => _$this._currencyName = currencyName;

  String? _currencyCode;
  String? get currencyCode => _$this._currencyCode;
  set currencyCode(String? currencyCode) => _$this._currencyCode = currencyCode;

  String? _currencySymbol;
  String? get currencySymbol => _$this._currencySymbol;
  set currencySymbol(String? currencySymbol) =>
      _$this._currencySymbol = currencySymbol;

  int? _currencyDecimalPlaces;
  int? get currencyDecimalPlaces => _$this._currencyDecimalPlaces;
  set currencyDecimalPlaces(int? currencyDecimalPlaces) =>
      _$this._currencyDecimalPlaces = currencyDecimalPlaces;

  String? _primaryCurrencyId;
  String? get primaryCurrencyId => _$this._primaryCurrencyId;
  set primaryCurrencyId(String? primaryCurrencyId) =>
      _$this._primaryCurrencyId = primaryCurrencyId;

  String? _primaryCurrencyName;
  String? get primaryCurrencyName => _$this._primaryCurrencyName;
  set primaryCurrencyName(String? primaryCurrencyName) =>
      _$this._primaryCurrencyName = primaryCurrencyName;

  String? _primaryCurrencyCode;
  String? get primaryCurrencyCode => _$this._primaryCurrencyCode;
  set primaryCurrencyCode(String? primaryCurrencyCode) =>
      _$this._primaryCurrencyCode = primaryCurrencyCode;

  String? _primaryCurrencySymbol;
  String? get primaryCurrencySymbol => _$this._primaryCurrencySymbol;
  set primaryCurrencySymbol(String? primaryCurrencySymbol) =>
      _$this._primaryCurrencySymbol = primaryCurrencySymbol;

  int? _primaryCurrencyDecimalPlaces;
  int? get primaryCurrencyDecimalPlaces => _$this._primaryCurrencyDecimalPlaces;
  set primaryCurrencyDecimalPlaces(int? primaryCurrencyDecimalPlaces) =>
      _$this._primaryCurrencyDecimalPlaces = primaryCurrencyDecimalPlaces;

  String? _amount;
  String? get amount => _$this._amount;
  set amount(String? amount) => _$this._amount = amount;

  String? _pcAmount;
  String? get pcAmount => _$this._pcAmount;
  set pcAmount(String? pcAmount) => _$this._pcAmount = pcAmount;

  String? _foreignAmount;
  String? get foreignAmount => _$this._foreignAmount;
  set foreignAmount(String? foreignAmount) =>
      _$this._foreignAmount = foreignAmount;

  String? _pcForeignAmount;
  String? get pcForeignAmount => _$this._pcForeignAmount;
  set pcForeignAmount(String? pcForeignAmount) =>
      _$this._pcForeignAmount = pcForeignAmount;

  String? _foreignCurrencyId;
  String? get foreignCurrencyId => _$this._foreignCurrencyId;
  set foreignCurrencyId(String? foreignCurrencyId) =>
      _$this._foreignCurrencyId = foreignCurrencyId;

  String? _foreignCurrencyName;
  String? get foreignCurrencyName => _$this._foreignCurrencyName;
  set foreignCurrencyName(String? foreignCurrencyName) =>
      _$this._foreignCurrencyName = foreignCurrencyName;

  String? _foreignCurrencyCode;
  String? get foreignCurrencyCode => _$this._foreignCurrencyCode;
  set foreignCurrencyCode(String? foreignCurrencyCode) =>
      _$this._foreignCurrencyCode = foreignCurrencyCode;

  String? _foreignCurrencySymbol;
  String? get foreignCurrencySymbol => _$this._foreignCurrencySymbol;
  set foreignCurrencySymbol(String? foreignCurrencySymbol) =>
      _$this._foreignCurrencySymbol = foreignCurrencySymbol;

  int? _foreignCurrencyDecimalPlaces;
  int? get foreignCurrencyDecimalPlaces => _$this._foreignCurrencyDecimalPlaces;
  set foreignCurrencyDecimalPlaces(int? foreignCurrencyDecimalPlaces) =>
      _$this._foreignCurrencyDecimalPlaces = foreignCurrencyDecimalPlaces;

  String? _budgetId;
  String? get budgetId => _$this._budgetId;
  set budgetId(String? budgetId) => _$this._budgetId = budgetId;

  String? _budgetName;
  String? get budgetName => _$this._budgetName;
  set budgetName(String? budgetName) => _$this._budgetName = budgetName;

  String? _categoryId;
  String? get categoryId => _$this._categoryId;
  set categoryId(String? categoryId) => _$this._categoryId = categoryId;

  String? _categoryName;
  String? get categoryName => _$this._categoryName;
  set categoryName(String? categoryName) => _$this._categoryName = categoryName;

  String? _sourceId;
  String? get sourceId => _$this._sourceId;
  set sourceId(String? sourceId) => _$this._sourceId = sourceId;

  String? _sourceName;
  String? get sourceName => _$this._sourceName;
  set sourceName(String? sourceName) => _$this._sourceName = sourceName;

  String? _sourceIban;
  String? get sourceIban => _$this._sourceIban;
  set sourceIban(String? sourceIban) => _$this._sourceIban = sourceIban;

  AccountTypeProperty? _sourceType;
  AccountTypeProperty? get sourceType => _$this._sourceType;
  set sourceType(AccountTypeProperty? sourceType) =>
      _$this._sourceType = sourceType;

  String? _destinationId;
  String? get destinationId => _$this._destinationId;
  set destinationId(String? destinationId) =>
      _$this._destinationId = destinationId;

  String? _destinationName;
  String? get destinationName => _$this._destinationName;
  set destinationName(String? destinationName) =>
      _$this._destinationName = destinationName;

  String? _destinationIban;
  String? get destinationIban => _$this._destinationIban;
  set destinationIban(String? destinationIban) =>
      _$this._destinationIban = destinationIban;

  AccountTypeProperty? _destinationType;
  AccountTypeProperty? get destinationType => _$this._destinationType;
  set destinationType(AccountTypeProperty? destinationType) =>
      _$this._destinationType = destinationType;

  ListBuilder<String>? _tags;
  ListBuilder<String> get tags => _$this._tags ??= ListBuilder<String>();
  set tags(ListBuilder<String>? tags) => _$this._tags = tags;

  String? _piggyBankId;
  String? get piggyBankId => _$this._piggyBankId;
  set piggyBankId(String? piggyBankId) => _$this._piggyBankId = piggyBankId;

  String? _piggyBankName;
  String? get piggyBankName => _$this._piggyBankName;
  set piggyBankName(String? piggyBankName) =>
      _$this._piggyBankName = piggyBankName;

  String? _subscriptionId;
  String? get subscriptionId => _$this._subscriptionId;
  set subscriptionId(String? subscriptionId) =>
      _$this._subscriptionId = subscriptionId;

  String? _subscriptionName;
  String? get subscriptionName => _$this._subscriptionName;
  set subscriptionName(String? subscriptionName) =>
      _$this._subscriptionName = subscriptionName;

  RecurrenceTransactionBuilder() {
    RecurrenceTransaction._defaults(this);
  }

  RecurrenceTransactionBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _description = $v.description;
      _objectHasCurrencySetting = $v.objectHasCurrencySetting;
      _currencyId = $v.currencyId;
      _currencyName = $v.currencyName;
      _currencyCode = $v.currencyCode;
      _currencySymbol = $v.currencySymbol;
      _currencyDecimalPlaces = $v.currencyDecimalPlaces;
      _primaryCurrencyId = $v.primaryCurrencyId;
      _primaryCurrencyName = $v.primaryCurrencyName;
      _primaryCurrencyCode = $v.primaryCurrencyCode;
      _primaryCurrencySymbol = $v.primaryCurrencySymbol;
      _primaryCurrencyDecimalPlaces = $v.primaryCurrencyDecimalPlaces;
      _amount = $v.amount;
      _pcAmount = $v.pcAmount;
      _foreignAmount = $v.foreignAmount;
      _pcForeignAmount = $v.pcForeignAmount;
      _foreignCurrencyId = $v.foreignCurrencyId;
      _foreignCurrencyName = $v.foreignCurrencyName;
      _foreignCurrencyCode = $v.foreignCurrencyCode;
      _foreignCurrencySymbol = $v.foreignCurrencySymbol;
      _foreignCurrencyDecimalPlaces = $v.foreignCurrencyDecimalPlaces;
      _budgetId = $v.budgetId;
      _budgetName = $v.budgetName;
      _categoryId = $v.categoryId;
      _categoryName = $v.categoryName;
      _sourceId = $v.sourceId;
      _sourceName = $v.sourceName;
      _sourceIban = $v.sourceIban;
      _sourceType = $v.sourceType;
      _destinationId = $v.destinationId;
      _destinationName = $v.destinationName;
      _destinationIban = $v.destinationIban;
      _destinationType = $v.destinationType;
      _tags = $v.tags?.toBuilder();
      _piggyBankId = $v.piggyBankId;
      _piggyBankName = $v.piggyBankName;
      _subscriptionId = $v.subscriptionId;
      _subscriptionName = $v.subscriptionName;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(RecurrenceTransaction other) {
    _$v = other as _$RecurrenceTransaction;
  }

  @override
  void update(void Function(RecurrenceTransactionBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  RecurrenceTransaction build() => _build();

  _$RecurrenceTransaction _build() {
    _$RecurrenceTransaction _$result;
    try {
      _$result = _$v ??
          _$RecurrenceTransaction._(
            id: id,
            description: BuiltValueNullFieldError.checkNotNull(
                description, r'RecurrenceTransaction', 'description'),
            objectHasCurrencySetting: objectHasCurrencySetting,
            currencyId: currencyId,
            currencyName: currencyName,
            currencyCode: currencyCode,
            currencySymbol: currencySymbol,
            currencyDecimalPlaces: currencyDecimalPlaces,
            primaryCurrencyId: primaryCurrencyId,
            primaryCurrencyName: primaryCurrencyName,
            primaryCurrencyCode: primaryCurrencyCode,
            primaryCurrencySymbol: primaryCurrencySymbol,
            primaryCurrencyDecimalPlaces: primaryCurrencyDecimalPlaces,
            amount: BuiltValueNullFieldError.checkNotNull(
                amount, r'RecurrenceTransaction', 'amount'),
            pcAmount: pcAmount,
            foreignAmount: foreignAmount,
            pcForeignAmount: pcForeignAmount,
            foreignCurrencyId: foreignCurrencyId,
            foreignCurrencyName: foreignCurrencyName,
            foreignCurrencyCode: foreignCurrencyCode,
            foreignCurrencySymbol: foreignCurrencySymbol,
            foreignCurrencyDecimalPlaces: foreignCurrencyDecimalPlaces,
            budgetId: budgetId,
            budgetName: budgetName,
            categoryId: categoryId,
            categoryName: categoryName,
            sourceId: sourceId,
            sourceName: sourceName,
            sourceIban: sourceIban,
            sourceType: sourceType,
            destinationId: destinationId,
            destinationName: destinationName,
            destinationIban: destinationIban,
            destinationType: destinationType,
            tags: _tags?.build(),
            piggyBankId: piggyBankId,
            piggyBankName: piggyBankName,
            subscriptionId: subscriptionId,
            subscriptionName: subscriptionName,
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'tags';
        _tags?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'RecurrenceTransaction', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
