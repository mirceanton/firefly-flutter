// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transaction_split_store.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$TransactionSplitStore extends TransactionSplitStore {
  @override
  final TransactionTypeProperty type;
  @override
  final DateTime date;
  @override
  final String amount;
  @override
  final String description;
  @override
  final int? order;
  @override
  final String? currencyId;
  @override
  final String? currencyCode;
  @override
  final String? foreignAmount;
  @override
  final String? foreignCurrencyId;
  @override
  final String? foreignCurrencyCode;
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
  final String? destinationId;
  @override
  final String? destinationName;
  @override
  final bool? reconciled;
  @override
  final int? piggyBankId;
  @override
  final String? piggyBankName;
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

  factory _$TransactionSplitStore(
          [void Function(TransactionSplitStoreBuilder)? updates]) =>
      (TransactionSplitStoreBuilder()..update(updates))._build();

  _$TransactionSplitStore._(
      {required this.type,
      required this.date,
      required this.amount,
      required this.description,
      this.order,
      this.currencyId,
      this.currencyCode,
      this.foreignAmount,
      this.foreignCurrencyId,
      this.foreignCurrencyCode,
      this.budgetId,
      this.budgetName,
      this.categoryId,
      this.categoryName,
      this.sourceId,
      this.sourceName,
      this.destinationId,
      this.destinationName,
      this.reconciled,
      this.piggyBankId,
      this.piggyBankName,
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
  TransactionSplitStore rebuild(
          void Function(TransactionSplitStoreBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  TransactionSplitStoreBuilder toBuilder() =>
      TransactionSplitStoreBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is TransactionSplitStore &&
        type == other.type &&
        date == other.date &&
        amount == other.amount &&
        description == other.description &&
        order == other.order &&
        currencyId == other.currencyId &&
        currencyCode == other.currencyCode &&
        foreignAmount == other.foreignAmount &&
        foreignCurrencyId == other.foreignCurrencyId &&
        foreignCurrencyCode == other.foreignCurrencyCode &&
        budgetId == other.budgetId &&
        budgetName == other.budgetName &&
        categoryId == other.categoryId &&
        categoryName == other.categoryName &&
        sourceId == other.sourceId &&
        sourceName == other.sourceName &&
        destinationId == other.destinationId &&
        destinationName == other.destinationName &&
        reconciled == other.reconciled &&
        piggyBankId == other.piggyBankId &&
        piggyBankName == other.piggyBankName &&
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
    _$hash = $jc(_$hash, type.hashCode);
    _$hash = $jc(_$hash, date.hashCode);
    _$hash = $jc(_$hash, amount.hashCode);
    _$hash = $jc(_$hash, description.hashCode);
    _$hash = $jc(_$hash, order.hashCode);
    _$hash = $jc(_$hash, currencyId.hashCode);
    _$hash = $jc(_$hash, currencyCode.hashCode);
    _$hash = $jc(_$hash, foreignAmount.hashCode);
    _$hash = $jc(_$hash, foreignCurrencyId.hashCode);
    _$hash = $jc(_$hash, foreignCurrencyCode.hashCode);
    _$hash = $jc(_$hash, budgetId.hashCode);
    _$hash = $jc(_$hash, budgetName.hashCode);
    _$hash = $jc(_$hash, categoryId.hashCode);
    _$hash = $jc(_$hash, categoryName.hashCode);
    _$hash = $jc(_$hash, sourceId.hashCode);
    _$hash = $jc(_$hash, sourceName.hashCode);
    _$hash = $jc(_$hash, destinationId.hashCode);
    _$hash = $jc(_$hash, destinationName.hashCode);
    _$hash = $jc(_$hash, reconciled.hashCode);
    _$hash = $jc(_$hash, piggyBankId.hashCode);
    _$hash = $jc(_$hash, piggyBankName.hashCode);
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
    return (newBuiltValueToStringHelper(r'TransactionSplitStore')
          ..add('type', type)
          ..add('date', date)
          ..add('amount', amount)
          ..add('description', description)
          ..add('order', order)
          ..add('currencyId', currencyId)
          ..add('currencyCode', currencyCode)
          ..add('foreignAmount', foreignAmount)
          ..add('foreignCurrencyId', foreignCurrencyId)
          ..add('foreignCurrencyCode', foreignCurrencyCode)
          ..add('budgetId', budgetId)
          ..add('budgetName', budgetName)
          ..add('categoryId', categoryId)
          ..add('categoryName', categoryName)
          ..add('sourceId', sourceId)
          ..add('sourceName', sourceName)
          ..add('destinationId', destinationId)
          ..add('destinationName', destinationName)
          ..add('reconciled', reconciled)
          ..add('piggyBankId', piggyBankId)
          ..add('piggyBankName', piggyBankName)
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

class TransactionSplitStoreBuilder
    implements Builder<TransactionSplitStore, TransactionSplitStoreBuilder> {
  _$TransactionSplitStore? _$v;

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

  String? _destinationId;
  String? get destinationId => _$this._destinationId;
  set destinationId(String? destinationId) =>
      _$this._destinationId = destinationId;

  String? _destinationName;
  String? get destinationName => _$this._destinationName;
  set destinationName(String? destinationName) =>
      _$this._destinationName = destinationName;

  bool? _reconciled;
  bool? get reconciled => _$this._reconciled;
  set reconciled(bool? reconciled) => _$this._reconciled = reconciled;

  int? _piggyBankId;
  int? get piggyBankId => _$this._piggyBankId;
  set piggyBankId(int? piggyBankId) => _$this._piggyBankId = piggyBankId;

  String? _piggyBankName;
  String? get piggyBankName => _$this._piggyBankName;
  set piggyBankName(String? piggyBankName) =>
      _$this._piggyBankName = piggyBankName;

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

  TransactionSplitStoreBuilder() {
    TransactionSplitStore._defaults(this);
  }

  TransactionSplitStoreBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _type = $v.type;
      _date = $v.date;
      _amount = $v.amount;
      _description = $v.description;
      _order = $v.order;
      _currencyId = $v.currencyId;
      _currencyCode = $v.currencyCode;
      _foreignAmount = $v.foreignAmount;
      _foreignCurrencyId = $v.foreignCurrencyId;
      _foreignCurrencyCode = $v.foreignCurrencyCode;
      _budgetId = $v.budgetId;
      _budgetName = $v.budgetName;
      _categoryId = $v.categoryId;
      _categoryName = $v.categoryName;
      _sourceId = $v.sourceId;
      _sourceName = $v.sourceName;
      _destinationId = $v.destinationId;
      _destinationName = $v.destinationName;
      _reconciled = $v.reconciled;
      _piggyBankId = $v.piggyBankId;
      _piggyBankName = $v.piggyBankName;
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
  void replace(TransactionSplitStore other) {
    _$v = other as _$TransactionSplitStore;
  }

  @override
  void update(void Function(TransactionSplitStoreBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  TransactionSplitStore build() => _build();

  _$TransactionSplitStore _build() {
    _$TransactionSplitStore _$result;
    try {
      _$result = _$v ??
          _$TransactionSplitStore._(
            type: BuiltValueNullFieldError.checkNotNull(
                type, r'TransactionSplitStore', 'type'),
            date: BuiltValueNullFieldError.checkNotNull(
                date, r'TransactionSplitStore', 'date'),
            amount: BuiltValueNullFieldError.checkNotNull(
                amount, r'TransactionSplitStore', 'amount'),
            description: BuiltValueNullFieldError.checkNotNull(
                description, r'TransactionSplitStore', 'description'),
            order: order,
            currencyId: currencyId,
            currencyCode: currencyCode,
            foreignAmount: foreignAmount,
            foreignCurrencyId: foreignCurrencyId,
            foreignCurrencyCode: foreignCurrencyCode,
            budgetId: budgetId,
            budgetName: budgetName,
            categoryId: categoryId,
            categoryName: categoryName,
            sourceId: sourceId,
            sourceName: sourceName,
            destinationId: destinationId,
            destinationName: destinationName,
            reconciled: reconciled,
            piggyBankId: piggyBankId,
            piggyBankName: piggyBankName,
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
            r'TransactionSplitStore', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
