// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transaction_split.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$TransactionSplit extends TransactionSplit {
  @override
  final String? user;
  @override
  final String? transactionJournalId;
  @override
  final TransactionTypeProperty type;
  @override
  final DateTime date;
  @override
  final int? order;
  @override
  final bool? objectHasCurrencySetting;
  @override
  final String? currencyId;
  @override
  final String? currencyCode;
  @override
  final String? currencySymbol;
  @override
  final String? currencyName;
  @override
  final int? currencyDecimalPlaces;
  @override
  final String? foreignCurrencyId;
  @override
  final String? foreignCurrencyCode;
  @override
  final String? foreignCurrencySymbol;
  @override
  final int? foreignCurrencyDecimalPlaces;
  @override
  final String? primaryCurrencyId;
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
  final String? sourceBalanceAfter;
  @override
  final String? pcSourceBalanceAfter;
  @override
  final String? destinationBalanceAfter;
  @override
  final String? pcDestinationBalanceAfter;
  @override
  final String description;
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
  final String? budgetId;
  @override
  final String? budgetName;
  @override
  final String? categoryId;
  @override
  final String? categoryName;
  @override
  final String? billId;
  @override
  final String? billName;
  @override
  final String? subscriptionId;
  @override
  final String? subscriptionName;
  @override
  final bool? reconciled;
  @override
  final String? notes;
  @override
  final BuiltList<String>? tags;
  @override
  final String? internalReference;
  @override
  final String? externalId;
  @override
  final String? externalUrl;
  @override
  final String? originalSource;
  @override
  final String? recurrenceId;
  @override
  final int? recurrenceTotal;
  @override
  final int? recurrenceCount;
  @override
  final String? importHashV2;
  @override
  final String? sepaCc;
  @override
  final String? sepaCtOp;
  @override
  final String? sepaCtId;
  @override
  final String? sepaDb;
  @override
  final String? sepaCountry;
  @override
  final String? sepaEp;
  @override
  final String? sepaCi;
  @override
  final String? sepaBatchId;
  @override
  final DateTime? interestDate;
  @override
  final DateTime? bookDate;
  @override
  final DateTime? processDate;
  @override
  final DateTime? dueDate;
  @override
  final DateTime? paymentDate;
  @override
  final DateTime? invoiceDate;
  @override
  final double? latitude;
  @override
  final double? longitude;
  @override
  final int? zoomLevel;
  @override
  final bool? hasAttachments;

  factory _$TransactionSplit(
          [void Function(TransactionSplitBuilder)? updates]) =>
      (TransactionSplitBuilder()..update(updates))._build();

  _$TransactionSplit._(
      {this.user,
      this.transactionJournalId,
      required this.type,
      required this.date,
      this.order,
      this.objectHasCurrencySetting,
      this.currencyId,
      this.currencyCode,
      this.currencySymbol,
      this.currencyName,
      this.currencyDecimalPlaces,
      this.foreignCurrencyId,
      this.foreignCurrencyCode,
      this.foreignCurrencySymbol,
      this.foreignCurrencyDecimalPlaces,
      this.primaryCurrencyId,
      this.primaryCurrencyCode,
      this.primaryCurrencySymbol,
      this.primaryCurrencyDecimalPlaces,
      required this.amount,
      this.pcAmount,
      this.foreignAmount,
      this.pcForeignAmount,
      this.sourceBalanceAfter,
      this.pcSourceBalanceAfter,
      this.destinationBalanceAfter,
      this.pcDestinationBalanceAfter,
      required this.description,
      this.sourceId,
      this.sourceName,
      this.sourceIban,
      this.sourceType,
      this.destinationId,
      this.destinationName,
      this.destinationIban,
      this.destinationType,
      this.budgetId,
      this.budgetName,
      this.categoryId,
      this.categoryName,
      this.billId,
      this.billName,
      this.subscriptionId,
      this.subscriptionName,
      this.reconciled,
      this.notes,
      this.tags,
      this.internalReference,
      this.externalId,
      this.externalUrl,
      this.originalSource,
      this.recurrenceId,
      this.recurrenceTotal,
      this.recurrenceCount,
      this.importHashV2,
      this.sepaCc,
      this.sepaCtOp,
      this.sepaCtId,
      this.sepaDb,
      this.sepaCountry,
      this.sepaEp,
      this.sepaCi,
      this.sepaBatchId,
      this.interestDate,
      this.bookDate,
      this.processDate,
      this.dueDate,
      this.paymentDate,
      this.invoiceDate,
      this.latitude,
      this.longitude,
      this.zoomLevel,
      this.hasAttachments})
      : super._();
  @override
  TransactionSplit rebuild(void Function(TransactionSplitBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  TransactionSplitBuilder toBuilder() =>
      TransactionSplitBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is TransactionSplit &&
        user == other.user &&
        transactionJournalId == other.transactionJournalId &&
        type == other.type &&
        date == other.date &&
        order == other.order &&
        objectHasCurrencySetting == other.objectHasCurrencySetting &&
        currencyId == other.currencyId &&
        currencyCode == other.currencyCode &&
        currencySymbol == other.currencySymbol &&
        currencyName == other.currencyName &&
        currencyDecimalPlaces == other.currencyDecimalPlaces &&
        foreignCurrencyId == other.foreignCurrencyId &&
        foreignCurrencyCode == other.foreignCurrencyCode &&
        foreignCurrencySymbol == other.foreignCurrencySymbol &&
        foreignCurrencyDecimalPlaces == other.foreignCurrencyDecimalPlaces &&
        primaryCurrencyId == other.primaryCurrencyId &&
        primaryCurrencyCode == other.primaryCurrencyCode &&
        primaryCurrencySymbol == other.primaryCurrencySymbol &&
        primaryCurrencyDecimalPlaces == other.primaryCurrencyDecimalPlaces &&
        amount == other.amount &&
        pcAmount == other.pcAmount &&
        foreignAmount == other.foreignAmount &&
        pcForeignAmount == other.pcForeignAmount &&
        sourceBalanceAfter == other.sourceBalanceAfter &&
        pcSourceBalanceAfter == other.pcSourceBalanceAfter &&
        destinationBalanceAfter == other.destinationBalanceAfter &&
        pcDestinationBalanceAfter == other.pcDestinationBalanceAfter &&
        description == other.description &&
        sourceId == other.sourceId &&
        sourceName == other.sourceName &&
        sourceIban == other.sourceIban &&
        sourceType == other.sourceType &&
        destinationId == other.destinationId &&
        destinationName == other.destinationName &&
        destinationIban == other.destinationIban &&
        destinationType == other.destinationType &&
        budgetId == other.budgetId &&
        budgetName == other.budgetName &&
        categoryId == other.categoryId &&
        categoryName == other.categoryName &&
        billId == other.billId &&
        billName == other.billName &&
        subscriptionId == other.subscriptionId &&
        subscriptionName == other.subscriptionName &&
        reconciled == other.reconciled &&
        notes == other.notes &&
        tags == other.tags &&
        internalReference == other.internalReference &&
        externalId == other.externalId &&
        externalUrl == other.externalUrl &&
        originalSource == other.originalSource &&
        recurrenceId == other.recurrenceId &&
        recurrenceTotal == other.recurrenceTotal &&
        recurrenceCount == other.recurrenceCount &&
        importHashV2 == other.importHashV2 &&
        sepaCc == other.sepaCc &&
        sepaCtOp == other.sepaCtOp &&
        sepaCtId == other.sepaCtId &&
        sepaDb == other.sepaDb &&
        sepaCountry == other.sepaCountry &&
        sepaEp == other.sepaEp &&
        sepaCi == other.sepaCi &&
        sepaBatchId == other.sepaBatchId &&
        interestDate == other.interestDate &&
        bookDate == other.bookDate &&
        processDate == other.processDate &&
        dueDate == other.dueDate &&
        paymentDate == other.paymentDate &&
        invoiceDate == other.invoiceDate &&
        latitude == other.latitude &&
        longitude == other.longitude &&
        zoomLevel == other.zoomLevel &&
        hasAttachments == other.hasAttachments;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, user.hashCode);
    _$hash = $jc(_$hash, transactionJournalId.hashCode);
    _$hash = $jc(_$hash, type.hashCode);
    _$hash = $jc(_$hash, date.hashCode);
    _$hash = $jc(_$hash, order.hashCode);
    _$hash = $jc(_$hash, objectHasCurrencySetting.hashCode);
    _$hash = $jc(_$hash, currencyId.hashCode);
    _$hash = $jc(_$hash, currencyCode.hashCode);
    _$hash = $jc(_$hash, currencySymbol.hashCode);
    _$hash = $jc(_$hash, currencyName.hashCode);
    _$hash = $jc(_$hash, currencyDecimalPlaces.hashCode);
    _$hash = $jc(_$hash, foreignCurrencyId.hashCode);
    _$hash = $jc(_$hash, foreignCurrencyCode.hashCode);
    _$hash = $jc(_$hash, foreignCurrencySymbol.hashCode);
    _$hash = $jc(_$hash, foreignCurrencyDecimalPlaces.hashCode);
    _$hash = $jc(_$hash, primaryCurrencyId.hashCode);
    _$hash = $jc(_$hash, primaryCurrencyCode.hashCode);
    _$hash = $jc(_$hash, primaryCurrencySymbol.hashCode);
    _$hash = $jc(_$hash, primaryCurrencyDecimalPlaces.hashCode);
    _$hash = $jc(_$hash, amount.hashCode);
    _$hash = $jc(_$hash, pcAmount.hashCode);
    _$hash = $jc(_$hash, foreignAmount.hashCode);
    _$hash = $jc(_$hash, pcForeignAmount.hashCode);
    _$hash = $jc(_$hash, sourceBalanceAfter.hashCode);
    _$hash = $jc(_$hash, pcSourceBalanceAfter.hashCode);
    _$hash = $jc(_$hash, destinationBalanceAfter.hashCode);
    _$hash = $jc(_$hash, pcDestinationBalanceAfter.hashCode);
    _$hash = $jc(_$hash, description.hashCode);
    _$hash = $jc(_$hash, sourceId.hashCode);
    _$hash = $jc(_$hash, sourceName.hashCode);
    _$hash = $jc(_$hash, sourceIban.hashCode);
    _$hash = $jc(_$hash, sourceType.hashCode);
    _$hash = $jc(_$hash, destinationId.hashCode);
    _$hash = $jc(_$hash, destinationName.hashCode);
    _$hash = $jc(_$hash, destinationIban.hashCode);
    _$hash = $jc(_$hash, destinationType.hashCode);
    _$hash = $jc(_$hash, budgetId.hashCode);
    _$hash = $jc(_$hash, budgetName.hashCode);
    _$hash = $jc(_$hash, categoryId.hashCode);
    _$hash = $jc(_$hash, categoryName.hashCode);
    _$hash = $jc(_$hash, billId.hashCode);
    _$hash = $jc(_$hash, billName.hashCode);
    _$hash = $jc(_$hash, subscriptionId.hashCode);
    _$hash = $jc(_$hash, subscriptionName.hashCode);
    _$hash = $jc(_$hash, reconciled.hashCode);
    _$hash = $jc(_$hash, notes.hashCode);
    _$hash = $jc(_$hash, tags.hashCode);
    _$hash = $jc(_$hash, internalReference.hashCode);
    _$hash = $jc(_$hash, externalId.hashCode);
    _$hash = $jc(_$hash, externalUrl.hashCode);
    _$hash = $jc(_$hash, originalSource.hashCode);
    _$hash = $jc(_$hash, recurrenceId.hashCode);
    _$hash = $jc(_$hash, recurrenceTotal.hashCode);
    _$hash = $jc(_$hash, recurrenceCount.hashCode);
    _$hash = $jc(_$hash, importHashV2.hashCode);
    _$hash = $jc(_$hash, sepaCc.hashCode);
    _$hash = $jc(_$hash, sepaCtOp.hashCode);
    _$hash = $jc(_$hash, sepaCtId.hashCode);
    _$hash = $jc(_$hash, sepaDb.hashCode);
    _$hash = $jc(_$hash, sepaCountry.hashCode);
    _$hash = $jc(_$hash, sepaEp.hashCode);
    _$hash = $jc(_$hash, sepaCi.hashCode);
    _$hash = $jc(_$hash, sepaBatchId.hashCode);
    _$hash = $jc(_$hash, interestDate.hashCode);
    _$hash = $jc(_$hash, bookDate.hashCode);
    _$hash = $jc(_$hash, processDate.hashCode);
    _$hash = $jc(_$hash, dueDate.hashCode);
    _$hash = $jc(_$hash, paymentDate.hashCode);
    _$hash = $jc(_$hash, invoiceDate.hashCode);
    _$hash = $jc(_$hash, latitude.hashCode);
    _$hash = $jc(_$hash, longitude.hashCode);
    _$hash = $jc(_$hash, zoomLevel.hashCode);
    _$hash = $jc(_$hash, hasAttachments.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'TransactionSplit')
          ..add('user', user)
          ..add('transactionJournalId', transactionJournalId)
          ..add('type', type)
          ..add('date', date)
          ..add('order', order)
          ..add('objectHasCurrencySetting', objectHasCurrencySetting)
          ..add('currencyId', currencyId)
          ..add('currencyCode', currencyCode)
          ..add('currencySymbol', currencySymbol)
          ..add('currencyName', currencyName)
          ..add('currencyDecimalPlaces', currencyDecimalPlaces)
          ..add('foreignCurrencyId', foreignCurrencyId)
          ..add('foreignCurrencyCode', foreignCurrencyCode)
          ..add('foreignCurrencySymbol', foreignCurrencySymbol)
          ..add('foreignCurrencyDecimalPlaces', foreignCurrencyDecimalPlaces)
          ..add('primaryCurrencyId', primaryCurrencyId)
          ..add('primaryCurrencyCode', primaryCurrencyCode)
          ..add('primaryCurrencySymbol', primaryCurrencySymbol)
          ..add('primaryCurrencyDecimalPlaces', primaryCurrencyDecimalPlaces)
          ..add('amount', amount)
          ..add('pcAmount', pcAmount)
          ..add('foreignAmount', foreignAmount)
          ..add('pcForeignAmount', pcForeignAmount)
          ..add('sourceBalanceAfter', sourceBalanceAfter)
          ..add('pcSourceBalanceAfter', pcSourceBalanceAfter)
          ..add('destinationBalanceAfter', destinationBalanceAfter)
          ..add('pcDestinationBalanceAfter', pcDestinationBalanceAfter)
          ..add('description', description)
          ..add('sourceId', sourceId)
          ..add('sourceName', sourceName)
          ..add('sourceIban', sourceIban)
          ..add('sourceType', sourceType)
          ..add('destinationId', destinationId)
          ..add('destinationName', destinationName)
          ..add('destinationIban', destinationIban)
          ..add('destinationType', destinationType)
          ..add('budgetId', budgetId)
          ..add('budgetName', budgetName)
          ..add('categoryId', categoryId)
          ..add('categoryName', categoryName)
          ..add('billId', billId)
          ..add('billName', billName)
          ..add('subscriptionId', subscriptionId)
          ..add('subscriptionName', subscriptionName)
          ..add('reconciled', reconciled)
          ..add('notes', notes)
          ..add('tags', tags)
          ..add('internalReference', internalReference)
          ..add('externalId', externalId)
          ..add('externalUrl', externalUrl)
          ..add('originalSource', originalSource)
          ..add('recurrenceId', recurrenceId)
          ..add('recurrenceTotal', recurrenceTotal)
          ..add('recurrenceCount', recurrenceCount)
          ..add('importHashV2', importHashV2)
          ..add('sepaCc', sepaCc)
          ..add('sepaCtOp', sepaCtOp)
          ..add('sepaCtId', sepaCtId)
          ..add('sepaDb', sepaDb)
          ..add('sepaCountry', sepaCountry)
          ..add('sepaEp', sepaEp)
          ..add('sepaCi', sepaCi)
          ..add('sepaBatchId', sepaBatchId)
          ..add('interestDate', interestDate)
          ..add('bookDate', bookDate)
          ..add('processDate', processDate)
          ..add('dueDate', dueDate)
          ..add('paymentDate', paymentDate)
          ..add('invoiceDate', invoiceDate)
          ..add('latitude', latitude)
          ..add('longitude', longitude)
          ..add('zoomLevel', zoomLevel)
          ..add('hasAttachments', hasAttachments))
        .toString();
  }
}

class TransactionSplitBuilder
    implements Builder<TransactionSplit, TransactionSplitBuilder> {
  _$TransactionSplit? _$v;

  String? _user;
  String? get user => _$this._user;
  set user(String? user) => _$this._user = user;

  String? _transactionJournalId;
  String? get transactionJournalId => _$this._transactionJournalId;
  set transactionJournalId(String? transactionJournalId) =>
      _$this._transactionJournalId = transactionJournalId;

  TransactionTypeProperty? _type;
  TransactionTypeProperty? get type => _$this._type;
  set type(TransactionTypeProperty? type) => _$this._type = type;

  DateTime? _date;
  DateTime? get date => _$this._date;
  set date(DateTime? date) => _$this._date = date;

  int? _order;
  int? get order => _$this._order;
  set order(int? order) => _$this._order = order;

  bool? _objectHasCurrencySetting;
  bool? get objectHasCurrencySetting => _$this._objectHasCurrencySetting;
  set objectHasCurrencySetting(bool? objectHasCurrencySetting) =>
      _$this._objectHasCurrencySetting = objectHasCurrencySetting;

  String? _currencyId;
  String? get currencyId => _$this._currencyId;
  set currencyId(String? currencyId) => _$this._currencyId = currencyId;

  String? _currencyCode;
  String? get currencyCode => _$this._currencyCode;
  set currencyCode(String? currencyCode) => _$this._currencyCode = currencyCode;

  String? _currencySymbol;
  String? get currencySymbol => _$this._currencySymbol;
  set currencySymbol(String? currencySymbol) =>
      _$this._currencySymbol = currencySymbol;

  String? _currencyName;
  String? get currencyName => _$this._currencyName;
  set currencyName(String? currencyName) => _$this._currencyName = currencyName;

  int? _currencyDecimalPlaces;
  int? get currencyDecimalPlaces => _$this._currencyDecimalPlaces;
  set currencyDecimalPlaces(int? currencyDecimalPlaces) =>
      _$this._currencyDecimalPlaces = currencyDecimalPlaces;

  String? _foreignCurrencyId;
  String? get foreignCurrencyId => _$this._foreignCurrencyId;
  set foreignCurrencyId(String? foreignCurrencyId) =>
      _$this._foreignCurrencyId = foreignCurrencyId;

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

  String? _primaryCurrencyId;
  String? get primaryCurrencyId => _$this._primaryCurrencyId;
  set primaryCurrencyId(String? primaryCurrencyId) =>
      _$this._primaryCurrencyId = primaryCurrencyId;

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

  String? _sourceBalanceAfter;
  String? get sourceBalanceAfter => _$this._sourceBalanceAfter;
  set sourceBalanceAfter(String? sourceBalanceAfter) =>
      _$this._sourceBalanceAfter = sourceBalanceAfter;

  String? _pcSourceBalanceAfter;
  String? get pcSourceBalanceAfter => _$this._pcSourceBalanceAfter;
  set pcSourceBalanceAfter(String? pcSourceBalanceAfter) =>
      _$this._pcSourceBalanceAfter = pcSourceBalanceAfter;

  String? _destinationBalanceAfter;
  String? get destinationBalanceAfter => _$this._destinationBalanceAfter;
  set destinationBalanceAfter(String? destinationBalanceAfter) =>
      _$this._destinationBalanceAfter = destinationBalanceAfter;

  String? _pcDestinationBalanceAfter;
  String? get pcDestinationBalanceAfter => _$this._pcDestinationBalanceAfter;
  set pcDestinationBalanceAfter(String? pcDestinationBalanceAfter) =>
      _$this._pcDestinationBalanceAfter = pcDestinationBalanceAfter;

  String? _description;
  String? get description => _$this._description;
  set description(String? description) => _$this._description = description;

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

  String? _billId;
  String? get billId => _$this._billId;
  set billId(String? billId) => _$this._billId = billId;

  String? _billName;
  String? get billName => _$this._billName;
  set billName(String? billName) => _$this._billName = billName;

  String? _subscriptionId;
  String? get subscriptionId => _$this._subscriptionId;
  set subscriptionId(String? subscriptionId) =>
      _$this._subscriptionId = subscriptionId;

  String? _subscriptionName;
  String? get subscriptionName => _$this._subscriptionName;
  set subscriptionName(String? subscriptionName) =>
      _$this._subscriptionName = subscriptionName;

  bool? _reconciled;
  bool? get reconciled => _$this._reconciled;
  set reconciled(bool? reconciled) => _$this._reconciled = reconciled;

  String? _notes;
  String? get notes => _$this._notes;
  set notes(String? notes) => _$this._notes = notes;

  ListBuilder<String>? _tags;
  ListBuilder<String> get tags => _$this._tags ??= ListBuilder<String>();
  set tags(ListBuilder<String>? tags) => _$this._tags = tags;

  String? _internalReference;
  String? get internalReference => _$this._internalReference;
  set internalReference(String? internalReference) =>
      _$this._internalReference = internalReference;

  String? _externalId;
  String? get externalId => _$this._externalId;
  set externalId(String? externalId) => _$this._externalId = externalId;

  String? _externalUrl;
  String? get externalUrl => _$this._externalUrl;
  set externalUrl(String? externalUrl) => _$this._externalUrl = externalUrl;

  String? _originalSource;
  String? get originalSource => _$this._originalSource;
  set originalSource(String? originalSource) =>
      _$this._originalSource = originalSource;

  String? _recurrenceId;
  String? get recurrenceId => _$this._recurrenceId;
  set recurrenceId(String? recurrenceId) => _$this._recurrenceId = recurrenceId;

  int? _recurrenceTotal;
  int? get recurrenceTotal => _$this._recurrenceTotal;
  set recurrenceTotal(int? recurrenceTotal) =>
      _$this._recurrenceTotal = recurrenceTotal;

  int? _recurrenceCount;
  int? get recurrenceCount => _$this._recurrenceCount;
  set recurrenceCount(int? recurrenceCount) =>
      _$this._recurrenceCount = recurrenceCount;

  String? _importHashV2;
  String? get importHashV2 => _$this._importHashV2;
  set importHashV2(String? importHashV2) => _$this._importHashV2 = importHashV2;

  String? _sepaCc;
  String? get sepaCc => _$this._sepaCc;
  set sepaCc(String? sepaCc) => _$this._sepaCc = sepaCc;

  String? _sepaCtOp;
  String? get sepaCtOp => _$this._sepaCtOp;
  set sepaCtOp(String? sepaCtOp) => _$this._sepaCtOp = sepaCtOp;

  String? _sepaCtId;
  String? get sepaCtId => _$this._sepaCtId;
  set sepaCtId(String? sepaCtId) => _$this._sepaCtId = sepaCtId;

  String? _sepaDb;
  String? get sepaDb => _$this._sepaDb;
  set sepaDb(String? sepaDb) => _$this._sepaDb = sepaDb;

  String? _sepaCountry;
  String? get sepaCountry => _$this._sepaCountry;
  set sepaCountry(String? sepaCountry) => _$this._sepaCountry = sepaCountry;

  String? _sepaEp;
  String? get sepaEp => _$this._sepaEp;
  set sepaEp(String? sepaEp) => _$this._sepaEp = sepaEp;

  String? _sepaCi;
  String? get sepaCi => _$this._sepaCi;
  set sepaCi(String? sepaCi) => _$this._sepaCi = sepaCi;

  String? _sepaBatchId;
  String? get sepaBatchId => _$this._sepaBatchId;
  set sepaBatchId(String? sepaBatchId) => _$this._sepaBatchId = sepaBatchId;

  DateTime? _interestDate;
  DateTime? get interestDate => _$this._interestDate;
  set interestDate(DateTime? interestDate) =>
      _$this._interestDate = interestDate;

  DateTime? _bookDate;
  DateTime? get bookDate => _$this._bookDate;
  set bookDate(DateTime? bookDate) => _$this._bookDate = bookDate;

  DateTime? _processDate;
  DateTime? get processDate => _$this._processDate;
  set processDate(DateTime? processDate) => _$this._processDate = processDate;

  DateTime? _dueDate;
  DateTime? get dueDate => _$this._dueDate;
  set dueDate(DateTime? dueDate) => _$this._dueDate = dueDate;

  DateTime? _paymentDate;
  DateTime? get paymentDate => _$this._paymentDate;
  set paymentDate(DateTime? paymentDate) => _$this._paymentDate = paymentDate;

  DateTime? _invoiceDate;
  DateTime? get invoiceDate => _$this._invoiceDate;
  set invoiceDate(DateTime? invoiceDate) => _$this._invoiceDate = invoiceDate;

  double? _latitude;
  double? get latitude => _$this._latitude;
  set latitude(double? latitude) => _$this._latitude = latitude;

  double? _longitude;
  double? get longitude => _$this._longitude;
  set longitude(double? longitude) => _$this._longitude = longitude;

  int? _zoomLevel;
  int? get zoomLevel => _$this._zoomLevel;
  set zoomLevel(int? zoomLevel) => _$this._zoomLevel = zoomLevel;

  bool? _hasAttachments;
  bool? get hasAttachments => _$this._hasAttachments;
  set hasAttachments(bool? hasAttachments) =>
      _$this._hasAttachments = hasAttachments;

  TransactionSplitBuilder() {
    TransactionSplit._defaults(this);
  }

  TransactionSplitBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _user = $v.user;
      _transactionJournalId = $v.transactionJournalId;
      _type = $v.type;
      _date = $v.date;
      _order = $v.order;
      _objectHasCurrencySetting = $v.objectHasCurrencySetting;
      _currencyId = $v.currencyId;
      _currencyCode = $v.currencyCode;
      _currencySymbol = $v.currencySymbol;
      _currencyName = $v.currencyName;
      _currencyDecimalPlaces = $v.currencyDecimalPlaces;
      _foreignCurrencyId = $v.foreignCurrencyId;
      _foreignCurrencyCode = $v.foreignCurrencyCode;
      _foreignCurrencySymbol = $v.foreignCurrencySymbol;
      _foreignCurrencyDecimalPlaces = $v.foreignCurrencyDecimalPlaces;
      _primaryCurrencyId = $v.primaryCurrencyId;
      _primaryCurrencyCode = $v.primaryCurrencyCode;
      _primaryCurrencySymbol = $v.primaryCurrencySymbol;
      _primaryCurrencyDecimalPlaces = $v.primaryCurrencyDecimalPlaces;
      _amount = $v.amount;
      _pcAmount = $v.pcAmount;
      _foreignAmount = $v.foreignAmount;
      _pcForeignAmount = $v.pcForeignAmount;
      _sourceBalanceAfter = $v.sourceBalanceAfter;
      _pcSourceBalanceAfter = $v.pcSourceBalanceAfter;
      _destinationBalanceAfter = $v.destinationBalanceAfter;
      _pcDestinationBalanceAfter = $v.pcDestinationBalanceAfter;
      _description = $v.description;
      _sourceId = $v.sourceId;
      _sourceName = $v.sourceName;
      _sourceIban = $v.sourceIban;
      _sourceType = $v.sourceType;
      _destinationId = $v.destinationId;
      _destinationName = $v.destinationName;
      _destinationIban = $v.destinationIban;
      _destinationType = $v.destinationType;
      _budgetId = $v.budgetId;
      _budgetName = $v.budgetName;
      _categoryId = $v.categoryId;
      _categoryName = $v.categoryName;
      _billId = $v.billId;
      _billName = $v.billName;
      _subscriptionId = $v.subscriptionId;
      _subscriptionName = $v.subscriptionName;
      _reconciled = $v.reconciled;
      _notes = $v.notes;
      _tags = $v.tags?.toBuilder();
      _internalReference = $v.internalReference;
      _externalId = $v.externalId;
      _externalUrl = $v.externalUrl;
      _originalSource = $v.originalSource;
      _recurrenceId = $v.recurrenceId;
      _recurrenceTotal = $v.recurrenceTotal;
      _recurrenceCount = $v.recurrenceCount;
      _importHashV2 = $v.importHashV2;
      _sepaCc = $v.sepaCc;
      _sepaCtOp = $v.sepaCtOp;
      _sepaCtId = $v.sepaCtId;
      _sepaDb = $v.sepaDb;
      _sepaCountry = $v.sepaCountry;
      _sepaEp = $v.sepaEp;
      _sepaCi = $v.sepaCi;
      _sepaBatchId = $v.sepaBatchId;
      _interestDate = $v.interestDate;
      _bookDate = $v.bookDate;
      _processDate = $v.processDate;
      _dueDate = $v.dueDate;
      _paymentDate = $v.paymentDate;
      _invoiceDate = $v.invoiceDate;
      _latitude = $v.latitude;
      _longitude = $v.longitude;
      _zoomLevel = $v.zoomLevel;
      _hasAttachments = $v.hasAttachments;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(TransactionSplit other) {
    _$v = other as _$TransactionSplit;
  }

  @override
  void update(void Function(TransactionSplitBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  TransactionSplit build() => _build();

  _$TransactionSplit _build() {
    _$TransactionSplit _$result;
    try {
      _$result = _$v ??
          _$TransactionSplit._(
            user: user,
            transactionJournalId: transactionJournalId,
            type: BuiltValueNullFieldError.checkNotNull(
                type, r'TransactionSplit', 'type'),
            date: BuiltValueNullFieldError.checkNotNull(
                date, r'TransactionSplit', 'date'),
            order: order,
            objectHasCurrencySetting: objectHasCurrencySetting,
            currencyId: currencyId,
            currencyCode: currencyCode,
            currencySymbol: currencySymbol,
            currencyName: currencyName,
            currencyDecimalPlaces: currencyDecimalPlaces,
            foreignCurrencyId: foreignCurrencyId,
            foreignCurrencyCode: foreignCurrencyCode,
            foreignCurrencySymbol: foreignCurrencySymbol,
            foreignCurrencyDecimalPlaces: foreignCurrencyDecimalPlaces,
            primaryCurrencyId: primaryCurrencyId,
            primaryCurrencyCode: primaryCurrencyCode,
            primaryCurrencySymbol: primaryCurrencySymbol,
            primaryCurrencyDecimalPlaces: primaryCurrencyDecimalPlaces,
            amount: BuiltValueNullFieldError.checkNotNull(
                amount, r'TransactionSplit', 'amount'),
            pcAmount: pcAmount,
            foreignAmount: foreignAmount,
            pcForeignAmount: pcForeignAmount,
            sourceBalanceAfter: sourceBalanceAfter,
            pcSourceBalanceAfter: pcSourceBalanceAfter,
            destinationBalanceAfter: destinationBalanceAfter,
            pcDestinationBalanceAfter: pcDestinationBalanceAfter,
            description: BuiltValueNullFieldError.checkNotNull(
                description, r'TransactionSplit', 'description'),
            sourceId: sourceId,
            sourceName: sourceName,
            sourceIban: sourceIban,
            sourceType: sourceType,
            destinationId: destinationId,
            destinationName: destinationName,
            destinationIban: destinationIban,
            destinationType: destinationType,
            budgetId: budgetId,
            budgetName: budgetName,
            categoryId: categoryId,
            categoryName: categoryName,
            billId: billId,
            billName: billName,
            subscriptionId: subscriptionId,
            subscriptionName: subscriptionName,
            reconciled: reconciled,
            notes: notes,
            tags: _tags?.build(),
            internalReference: internalReference,
            externalId: externalId,
            externalUrl: externalUrl,
            originalSource: originalSource,
            recurrenceId: recurrenceId,
            recurrenceTotal: recurrenceTotal,
            recurrenceCount: recurrenceCount,
            importHashV2: importHashV2,
            sepaCc: sepaCc,
            sepaCtOp: sepaCtOp,
            sepaCtId: sepaCtId,
            sepaDb: sepaDb,
            sepaCountry: sepaCountry,
            sepaEp: sepaEp,
            sepaCi: sepaCi,
            sepaBatchId: sepaBatchId,
            interestDate: interestDate,
            bookDate: bookDate,
            processDate: processDate,
            dueDate: dueDate,
            paymentDate: paymentDate,
            invoiceDate: invoiceDate,
            latitude: latitude,
            longitude: longitude,
            zoomLevel: zoomLevel,
            hasAttachments: hasAttachments,
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'tags';
        _tags?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'TransactionSplit', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
