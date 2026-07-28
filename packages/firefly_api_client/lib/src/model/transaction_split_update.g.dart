// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transaction_split_update.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$TransactionSplitUpdate extends TransactionSplitUpdate {
  @override
  final String? transactionJournalId;
  @override
  final TransactionTypeProperty? type;
  @override
  final DateTime? date;
  @override
  final String? amount;
  @override
  final String? description;
  @override
  final int? order;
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
  final String? foreignAmount;
  @override
  final String? foreignCurrencyId;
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
  final String? destinationId;
  @override
  final String? destinationName;
  @override
  final String? destinationIban;
  @override
  final bool? reconciled;
  @override
  final String? billId;
  @override
  final String? billName;
  @override
  final BuiltList<String>? tags;
  @override
  final String? notes;
  @override
  final String? internalReference;
  @override
  final String? externalId;
  @override
  final String? externalUrl;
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

  factory _$TransactionSplitUpdate(
          [void Function(TransactionSplitUpdateBuilder)? updates]) =>
      (TransactionSplitUpdateBuilder()..update(updates))._build();

  _$TransactionSplitUpdate._(
      {this.transactionJournalId,
      this.type,
      this.date,
      this.amount,
      this.description,
      this.order,
      this.currencyId,
      this.currencyCode,
      this.currencySymbol,
      this.currencyName,
      this.currencyDecimalPlaces,
      this.foreignAmount,
      this.foreignCurrencyId,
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
      this.destinationId,
      this.destinationName,
      this.destinationIban,
      this.reconciled,
      this.billId,
      this.billName,
      this.tags,
      this.notes,
      this.internalReference,
      this.externalId,
      this.externalUrl,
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
      this.invoiceDate})
      : super._();
  @override
  TransactionSplitUpdate rebuild(
          void Function(TransactionSplitUpdateBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  TransactionSplitUpdateBuilder toBuilder() =>
      TransactionSplitUpdateBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is TransactionSplitUpdate &&
        transactionJournalId == other.transactionJournalId &&
        type == other.type &&
        date == other.date &&
        amount == other.amount &&
        description == other.description &&
        order == other.order &&
        currencyId == other.currencyId &&
        currencyCode == other.currencyCode &&
        currencySymbol == other.currencySymbol &&
        currencyName == other.currencyName &&
        currencyDecimalPlaces == other.currencyDecimalPlaces &&
        foreignAmount == other.foreignAmount &&
        foreignCurrencyId == other.foreignCurrencyId &&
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
        destinationId == other.destinationId &&
        destinationName == other.destinationName &&
        destinationIban == other.destinationIban &&
        reconciled == other.reconciled &&
        billId == other.billId &&
        billName == other.billName &&
        tags == other.tags &&
        notes == other.notes &&
        internalReference == other.internalReference &&
        externalId == other.externalId &&
        externalUrl == other.externalUrl &&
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
        invoiceDate == other.invoiceDate;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, transactionJournalId.hashCode);
    _$hash = $jc(_$hash, type.hashCode);
    _$hash = $jc(_$hash, date.hashCode);
    _$hash = $jc(_$hash, amount.hashCode);
    _$hash = $jc(_$hash, description.hashCode);
    _$hash = $jc(_$hash, order.hashCode);
    _$hash = $jc(_$hash, currencyId.hashCode);
    _$hash = $jc(_$hash, currencyCode.hashCode);
    _$hash = $jc(_$hash, currencySymbol.hashCode);
    _$hash = $jc(_$hash, currencyName.hashCode);
    _$hash = $jc(_$hash, currencyDecimalPlaces.hashCode);
    _$hash = $jc(_$hash, foreignAmount.hashCode);
    _$hash = $jc(_$hash, foreignCurrencyId.hashCode);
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
    _$hash = $jc(_$hash, destinationId.hashCode);
    _$hash = $jc(_$hash, destinationName.hashCode);
    _$hash = $jc(_$hash, destinationIban.hashCode);
    _$hash = $jc(_$hash, reconciled.hashCode);
    _$hash = $jc(_$hash, billId.hashCode);
    _$hash = $jc(_$hash, billName.hashCode);
    _$hash = $jc(_$hash, tags.hashCode);
    _$hash = $jc(_$hash, notes.hashCode);
    _$hash = $jc(_$hash, internalReference.hashCode);
    _$hash = $jc(_$hash, externalId.hashCode);
    _$hash = $jc(_$hash, externalUrl.hashCode);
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
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'TransactionSplitUpdate')
          ..add('transactionJournalId', transactionJournalId)
          ..add('type', type)
          ..add('date', date)
          ..add('amount', amount)
          ..add('description', description)
          ..add('order', order)
          ..add('currencyId', currencyId)
          ..add('currencyCode', currencyCode)
          ..add('currencySymbol', currencySymbol)
          ..add('currencyName', currencyName)
          ..add('currencyDecimalPlaces', currencyDecimalPlaces)
          ..add('foreignAmount', foreignAmount)
          ..add('foreignCurrencyId', foreignCurrencyId)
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
          ..add('destinationId', destinationId)
          ..add('destinationName', destinationName)
          ..add('destinationIban', destinationIban)
          ..add('reconciled', reconciled)
          ..add('billId', billId)
          ..add('billName', billName)
          ..add('tags', tags)
          ..add('notes', notes)
          ..add('internalReference', internalReference)
          ..add('externalId', externalId)
          ..add('externalUrl', externalUrl)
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
          ..add('invoiceDate', invoiceDate))
        .toString();
  }
}

class TransactionSplitUpdateBuilder
    implements Builder<TransactionSplitUpdate, TransactionSplitUpdateBuilder> {
  _$TransactionSplitUpdate? _$v;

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

  String? _amount;
  String? get amount => _$this._amount;
  set amount(String? amount) => _$this._amount = amount;

  String? _description;
  String? get description => _$this._description;
  set description(String? description) => _$this._description = description;

  int? _order;
  int? get order => _$this._order;
  set order(int? order) => _$this._order = order;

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

  String? _foreignAmount;
  String? get foreignAmount => _$this._foreignAmount;
  set foreignAmount(String? foreignAmount) =>
      _$this._foreignAmount = foreignAmount;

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

  bool? _reconciled;
  bool? get reconciled => _$this._reconciled;
  set reconciled(bool? reconciled) => _$this._reconciled = reconciled;

  String? _billId;
  String? get billId => _$this._billId;
  set billId(String? billId) => _$this._billId = billId;

  String? _billName;
  String? get billName => _$this._billName;
  set billName(String? billName) => _$this._billName = billName;

  ListBuilder<String>? _tags;
  ListBuilder<String> get tags => _$this._tags ??= ListBuilder<String>();
  set tags(ListBuilder<String>? tags) => _$this._tags = tags;

  String? _notes;
  String? get notes => _$this._notes;
  set notes(String? notes) => _$this._notes = notes;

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

  TransactionSplitUpdateBuilder() {
    TransactionSplitUpdate._defaults(this);
  }

  TransactionSplitUpdateBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _transactionJournalId = $v.transactionJournalId;
      _type = $v.type;
      _date = $v.date;
      _amount = $v.amount;
      _description = $v.description;
      _order = $v.order;
      _currencyId = $v.currencyId;
      _currencyCode = $v.currencyCode;
      _currencySymbol = $v.currencySymbol;
      _currencyName = $v.currencyName;
      _currencyDecimalPlaces = $v.currencyDecimalPlaces;
      _foreignAmount = $v.foreignAmount;
      _foreignCurrencyId = $v.foreignCurrencyId;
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
      _destinationId = $v.destinationId;
      _destinationName = $v.destinationName;
      _destinationIban = $v.destinationIban;
      _reconciled = $v.reconciled;
      _billId = $v.billId;
      _billName = $v.billName;
      _tags = $v.tags?.toBuilder();
      _notes = $v.notes;
      _internalReference = $v.internalReference;
      _externalId = $v.externalId;
      _externalUrl = $v.externalUrl;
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
      _$v = null;
    }
    return this;
  }

  @override
  void replace(TransactionSplitUpdate other) {
    _$v = other as _$TransactionSplitUpdate;
  }

  @override
  void update(void Function(TransactionSplitUpdateBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  TransactionSplitUpdate build() => _build();

  _$TransactionSplitUpdate _build() {
    _$TransactionSplitUpdate _$result;
    try {
      _$result = _$v ??
          _$TransactionSplitUpdate._(
            transactionJournalId: transactionJournalId,
            type: type,
            date: date,
            amount: amount,
            description: description,
            order: order,
            currencyId: currencyId,
            currencyCode: currencyCode,
            currencySymbol: currencySymbol,
            currencyName: currencyName,
            currencyDecimalPlaces: currencyDecimalPlaces,
            foreignAmount: foreignAmount,
            foreignCurrencyId: foreignCurrencyId,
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
            destinationId: destinationId,
            destinationName: destinationName,
            destinationIban: destinationIban,
            reconciled: reconciled,
            billId: billId,
            billName: billName,
            tags: _tags?.build(),
            notes: notes,
            internalReference: internalReference,
            externalId: externalId,
            externalUrl: externalUrl,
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
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'tags';
        _tags?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'TransactionSplitUpdate', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
