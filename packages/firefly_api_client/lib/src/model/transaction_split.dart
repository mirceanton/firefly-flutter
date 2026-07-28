//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:firefly_api_client/src/model/account_type_property.dart';
import 'package:firefly_api_client/src/model/transaction_type_property.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'transaction_split.g.dart';

/// TransactionSplit
///
/// Properties:
/// * [user] - User ID
/// * [transactionJournalId] - ID of the underlying transaction journal. Each transaction consists of a transaction group (see the top ID) and one or more journals making up the splits of the transaction. 
/// * [type] 
/// * [date] - Date of the transaction
/// * [order] - Order of this entry in the list of transactions.
/// * [objectHasCurrencySetting] - Indicates whether the transaction has a currency setting. For transactions this is always true.
/// * [currencyId] - Currency ID for the currency of this transaction.
/// * [currencyCode] - Currency code for the currency of this transaction.
/// * [currencySymbol] - Currency symbol for the currency of this transaction.
/// * [currencyName] - Currency name for the currency of this transaction.
/// * [currencyDecimalPlaces] - Number of decimals used in this currency.
/// * [foreignCurrencyId] - Currency ID of the foreign currency, if this transaction has a foreign amount.
/// * [foreignCurrencyCode] - Currency code of the foreign currency. Default is NULL.
/// * [foreignCurrencySymbol] 
/// * [foreignCurrencyDecimalPlaces] - Number of decimals in the foreign currency.
/// * [primaryCurrencyId] - Returns the primary currency ID of the administration. This currency is used as the currency for all `pc_*` amount and balance fields of this account.
/// * [primaryCurrencyCode] - Returns the primary currency code of the administration. This currency is used as the currency for all `pc_*` amount and balance fields of this account.
/// * [primaryCurrencySymbol] - See the other `primary_*` fields.
/// * [primaryCurrencyDecimalPlaces] - See the other `primary_*` fields.
/// * [amount] - Amount of the transaction.
/// * [pcAmount] - Amount of the transaction in the primary currency of this administration. The `primary_currency_*` fields reflect the currency used. This field is NULL if the user does have 'convert to primary' set to true in their settings.
/// * [foreignAmount] - The amount in the set foreign currency. May be NULL if the transaction does not have a foreign amount.
/// * [pcForeignAmount] - Foreign amount of the transaction in the primary currency of this administration. The `primary_currency_*` fields reflect the currency used. This field is NULL if the user does have 'convert to primary' set to true in their settings.
/// * [sourceBalanceAfter] - The balance of the source account. This is the balance in the account's currency which may be different from this transaction, and is not provided in this model.
/// * [pcSourceBalanceAfter] - The balance of the source account in the primary currency of this administration. The `primary_currency_*` fields reflect the currency used. This field is NULL if the user does have 'convert to primary' set to true in their settings.
/// * [destinationBalanceAfter] - The balance of the destination account. This is the balance in the account's currency which may be different from this transaction, and is not provided in this model.
/// * [pcDestinationBalanceAfter] - The balance of the destination account in the primary currency of this administration. The `primary_currency_*` fields reflect the currency used. This field is NULL if the user does have 'convert to primary' set to true in their settings.
/// * [description] - Description of the transaction.
/// * [sourceId] - ID of the source account. For a withdrawal or a transfer, this must always be an asset account. For deposits, this must be a revenue account.
/// * [sourceName] - Name of the source account. For a withdrawal or a transfer, this must always be an asset account. For deposits, this must be a revenue account. Can be used instead of the source_id. If the transaction is a deposit, the source_name can be filled in freely: the account will be created based on the name.
/// * [sourceIban] 
/// * [sourceType] 
/// * [destinationId] - ID of the destination account. For a deposit or a transfer, this must always be an asset account. For withdrawals this must be an expense account.
/// * [destinationName] - Name of the destination account. You can submit the name instead of the ID. For everything except transfers, the account will be auto-generated if unknown, so submitting a name is enough.
/// * [destinationIban] 
/// * [destinationType] 
/// * [budgetId] - The budget ID for this transaction.
/// * [budgetName] - The name of the budget used.
/// * [categoryId] - The category ID for this transaction.
/// * [categoryName] - The name of the category to be used. If the category is unknown, it will be created. If the ID and the name point to different categories, the ID overrules the name.
/// * [billId] - The associated subscription ID for this transaction. `bill` refers to the OLD name for subscriptions and this field will be removed.
/// * [billName] - The associated subscription name for this transaction. `bill` refers to the OLD name for subscriptions and this field will be removed.
/// * [subscriptionId] - The associated subscription ID for this transaction.
/// * [subscriptionName] - The associated subscription name for this transaction.
/// * [reconciled] - If the transaction has been reconciled already. When you set this, the amount can no longer be edited by the user.
/// * [notes] 
/// * [tags] - Array of tags.
/// * [internalReference] - Reference to internal reference of other systems.
/// * [externalId] - Reference to external ID in other systems.
/// * [externalUrl] - External, custom URL for this transaction.
/// * [originalSource] - System generated identifier for original creator of transaction.
/// * [recurrenceId] - Reference to recurrence that made the transaction.
/// * [recurrenceTotal] - Total number of transactions expected to be created by this recurrence repetition. Will be 0 if infinite.
/// * [recurrenceCount] - The # of the current transaction created under this recurrence.
/// * [importHashV2] - Hash value of original import transaction (for duplicate detection).
/// * [sepaCc] - SEPA Clearing Code
/// * [sepaCtOp] - SEPA Opposing Account Identifier
/// * [sepaCtId] - SEPA end-to-end Identifier
/// * [sepaDb] - SEPA mandate identifier
/// * [sepaCountry] - SEPA Country
/// * [sepaEp] - SEPA External Purpose indicator
/// * [sepaCi] - SEPA Creditor Identifier
/// * [sepaBatchId] - SEPA Batch ID
/// * [interestDate] 
/// * [bookDate] 
/// * [processDate] 
/// * [dueDate] 
/// * [paymentDate] 
/// * [invoiceDate] 
/// * [latitude] - Latitude of the transaction's location, if applicable. Can be used to draw a map.
/// * [longitude] - Latitude of the transaction's location, if applicable. Can be used to draw a map.
/// * [zoomLevel] - Zoom level for the map, if drawn. This to set the box right. Unfortunately this is a proprietary value because each map provider has different zoom levels.
/// * [hasAttachments] - If the transaction has attachments.
@BuiltValue()
abstract class TransactionSplit implements Built<TransactionSplit, TransactionSplitBuilder> {
  /// User ID
  @BuiltValueField(wireName: r'user')
  String? get user;

  /// ID of the underlying transaction journal. Each transaction consists of a transaction group (see the top ID) and one or more journals making up the splits of the transaction. 
  @BuiltValueField(wireName: r'transaction_journal_id')
  String? get transactionJournalId;

  @BuiltValueField(wireName: r'type')
  TransactionTypeProperty get type;
  // enum typeEnum {  withdrawal,  deposit,  transfer,  reconciliation,  opening balance,  };

  /// Date of the transaction
  @BuiltValueField(wireName: r'date')
  DateTime get date;

  /// Order of this entry in the list of transactions.
  @BuiltValueField(wireName: r'order')
  int? get order;

  /// Indicates whether the transaction has a currency setting. For transactions this is always true.
  @BuiltValueField(wireName: r'object_has_currency_setting')
  bool? get objectHasCurrencySetting;

  /// Currency ID for the currency of this transaction.
  @BuiltValueField(wireName: r'currency_id')
  String? get currencyId;

  /// Currency code for the currency of this transaction.
  @BuiltValueField(wireName: r'currency_code')
  String? get currencyCode;

  /// Currency symbol for the currency of this transaction.
  @BuiltValueField(wireName: r'currency_symbol')
  String? get currencySymbol;

  /// Currency name for the currency of this transaction.
  @BuiltValueField(wireName: r'currency_name')
  String? get currencyName;

  /// Number of decimals used in this currency.
  @BuiltValueField(wireName: r'currency_decimal_places')
  int? get currencyDecimalPlaces;

  /// Currency ID of the foreign currency, if this transaction has a foreign amount.
  @BuiltValueField(wireName: r'foreign_currency_id')
  String? get foreignCurrencyId;

  /// Currency code of the foreign currency. Default is NULL.
  @BuiltValueField(wireName: r'foreign_currency_code')
  String? get foreignCurrencyCode;

  @BuiltValueField(wireName: r'foreign_currency_symbol')
  String? get foreignCurrencySymbol;

  /// Number of decimals in the foreign currency.
  @BuiltValueField(wireName: r'foreign_currency_decimal_places')
  int? get foreignCurrencyDecimalPlaces;

  /// Returns the primary currency ID of the administration. This currency is used as the currency for all `pc_*` amount and balance fields of this account.
  @BuiltValueField(wireName: r'primary_currency_id')
  String? get primaryCurrencyId;

  /// Returns the primary currency code of the administration. This currency is used as the currency for all `pc_*` amount and balance fields of this account.
  @BuiltValueField(wireName: r'primary_currency_code')
  String? get primaryCurrencyCode;

  /// See the other `primary_*` fields.
  @BuiltValueField(wireName: r'primary_currency_symbol')
  String? get primaryCurrencySymbol;

  /// See the other `primary_*` fields.
  @BuiltValueField(wireName: r'primary_currency_decimal_places')
  int? get primaryCurrencyDecimalPlaces;

  /// Amount of the transaction.
  @BuiltValueField(wireName: r'amount')
  String get amount;

  /// Amount of the transaction in the primary currency of this administration. The `primary_currency_*` fields reflect the currency used. This field is NULL if the user does have 'convert to primary' set to true in their settings.
  @BuiltValueField(wireName: r'pc_amount')
  String? get pcAmount;

  /// The amount in the set foreign currency. May be NULL if the transaction does not have a foreign amount.
  @BuiltValueField(wireName: r'foreign_amount')
  String? get foreignAmount;

  /// Foreign amount of the transaction in the primary currency of this administration. The `primary_currency_*` fields reflect the currency used. This field is NULL if the user does have 'convert to primary' set to true in their settings.
  @BuiltValueField(wireName: r'pc_foreign_amount')
  String? get pcForeignAmount;

  /// The balance of the source account. This is the balance in the account's currency which may be different from this transaction, and is not provided in this model.
  @BuiltValueField(wireName: r'source_balance_after')
  String? get sourceBalanceAfter;

  /// The balance of the source account in the primary currency of this administration. The `primary_currency_*` fields reflect the currency used. This field is NULL if the user does have 'convert to primary' set to true in their settings.
  @BuiltValueField(wireName: r'pc_source_balance_after')
  String? get pcSourceBalanceAfter;

  /// The balance of the destination account. This is the balance in the account's currency which may be different from this transaction, and is not provided in this model.
  @BuiltValueField(wireName: r'destination_balance_after')
  String? get destinationBalanceAfter;

  /// The balance of the destination account in the primary currency of this administration. The `primary_currency_*` fields reflect the currency used. This field is NULL if the user does have 'convert to primary' set to true in their settings.
  @BuiltValueField(wireName: r'pc_destination_balance_after')
  String? get pcDestinationBalanceAfter;

  /// Description of the transaction.
  @BuiltValueField(wireName: r'description')
  String get description;

  /// ID of the source account. For a withdrawal or a transfer, this must always be an asset account. For deposits, this must be a revenue account.
  @BuiltValueField(wireName: r'source_id')
  String? get sourceId;

  /// Name of the source account. For a withdrawal or a transfer, this must always be an asset account. For deposits, this must be a revenue account. Can be used instead of the source_id. If the transaction is a deposit, the source_name can be filled in freely: the account will be created based on the name.
  @BuiltValueField(wireName: r'source_name')
  String? get sourceName;

  @BuiltValueField(wireName: r'source_iban')
  String? get sourceIban;

  @BuiltValueField(wireName: r'source_type')
  AccountTypeProperty? get sourceType;
  // enum sourceTypeEnum {  Default account,  Cash account,  Asset account,  Expense account,  Revenue account,  Initial balance account,  Beneficiary account,  Import account,  Reconciliation account,  Loan,  Debt,  Mortgage,  };

  /// ID of the destination account. For a deposit or a transfer, this must always be an asset account. For withdrawals this must be an expense account.
  @BuiltValueField(wireName: r'destination_id')
  String? get destinationId;

  /// Name of the destination account. You can submit the name instead of the ID. For everything except transfers, the account will be auto-generated if unknown, so submitting a name is enough.
  @BuiltValueField(wireName: r'destination_name')
  String? get destinationName;

  @BuiltValueField(wireName: r'destination_iban')
  String? get destinationIban;

  @BuiltValueField(wireName: r'destination_type')
  AccountTypeProperty? get destinationType;
  // enum destinationTypeEnum {  Default account,  Cash account,  Asset account,  Expense account,  Revenue account,  Initial balance account,  Beneficiary account,  Import account,  Reconciliation account,  Loan,  Debt,  Mortgage,  };

  /// The budget ID for this transaction.
  @BuiltValueField(wireName: r'budget_id')
  String? get budgetId;

  /// The name of the budget used.
  @BuiltValueField(wireName: r'budget_name')
  String? get budgetName;

  /// The category ID for this transaction.
  @BuiltValueField(wireName: r'category_id')
  String? get categoryId;

  /// The name of the category to be used. If the category is unknown, it will be created. If the ID and the name point to different categories, the ID overrules the name.
  @BuiltValueField(wireName: r'category_name')
  String? get categoryName;

  /// The associated subscription ID for this transaction. `bill` refers to the OLD name for subscriptions and this field will be removed.
  @BuiltValueField(wireName: r'bill_id')
  String? get billId;

  /// The associated subscription name for this transaction. `bill` refers to the OLD name for subscriptions and this field will be removed.
  @BuiltValueField(wireName: r'bill_name')
  String? get billName;

  /// The associated subscription ID for this transaction.
  @BuiltValueField(wireName: r'subscription_id')
  String? get subscriptionId;

  /// The associated subscription name for this transaction.
  @BuiltValueField(wireName: r'subscription_name')
  String? get subscriptionName;

  /// If the transaction has been reconciled already. When you set this, the amount can no longer be edited by the user.
  @BuiltValueField(wireName: r'reconciled')
  bool? get reconciled;

  @BuiltValueField(wireName: r'notes')
  String? get notes;

  /// Array of tags.
  @BuiltValueField(wireName: r'tags')
  BuiltList<String>? get tags;

  /// Reference to internal reference of other systems.
  @BuiltValueField(wireName: r'internal_reference')
  String? get internalReference;

  /// Reference to external ID in other systems.
  @BuiltValueField(wireName: r'external_id')
  String? get externalId;

  /// External, custom URL for this transaction.
  @BuiltValueField(wireName: r'external_url')
  String? get externalUrl;

  /// System generated identifier for original creator of transaction.
  @BuiltValueField(wireName: r'original_source')
  String? get originalSource;

  /// Reference to recurrence that made the transaction.
  @BuiltValueField(wireName: r'recurrence_id')
  String? get recurrenceId;

  /// Total number of transactions expected to be created by this recurrence repetition. Will be 0 if infinite.
  @BuiltValueField(wireName: r'recurrence_total')
  int? get recurrenceTotal;

  /// The # of the current transaction created under this recurrence.
  @BuiltValueField(wireName: r'recurrence_count')
  int? get recurrenceCount;

  /// Hash value of original import transaction (for duplicate detection).
  @BuiltValueField(wireName: r'import_hash_v2')
  String? get importHashV2;

  /// SEPA Clearing Code
  @BuiltValueField(wireName: r'sepa_cc')
  String? get sepaCc;

  /// SEPA Opposing Account Identifier
  @BuiltValueField(wireName: r'sepa_ct_op')
  String? get sepaCtOp;

  /// SEPA end-to-end Identifier
  @BuiltValueField(wireName: r'sepa_ct_id')
  String? get sepaCtId;

  /// SEPA mandate identifier
  @BuiltValueField(wireName: r'sepa_db')
  String? get sepaDb;

  /// SEPA Country
  @BuiltValueField(wireName: r'sepa_country')
  String? get sepaCountry;

  /// SEPA External Purpose indicator
  @BuiltValueField(wireName: r'sepa_ep')
  String? get sepaEp;

  /// SEPA Creditor Identifier
  @BuiltValueField(wireName: r'sepa_ci')
  String? get sepaCi;

  /// SEPA Batch ID
  @BuiltValueField(wireName: r'sepa_batch_id')
  String? get sepaBatchId;

  @BuiltValueField(wireName: r'interest_date')
  DateTime? get interestDate;

  @BuiltValueField(wireName: r'book_date')
  DateTime? get bookDate;

  @BuiltValueField(wireName: r'process_date')
  DateTime? get processDate;

  @BuiltValueField(wireName: r'due_date')
  DateTime? get dueDate;

  @BuiltValueField(wireName: r'payment_date')
  DateTime? get paymentDate;

  @BuiltValueField(wireName: r'invoice_date')
  DateTime? get invoiceDate;

  /// Latitude of the transaction's location, if applicable. Can be used to draw a map.
  @BuiltValueField(wireName: r'latitude')
  double? get latitude;

  /// Latitude of the transaction's location, if applicable. Can be used to draw a map.
  @BuiltValueField(wireName: r'longitude')
  double? get longitude;

  /// Zoom level for the map, if drawn. This to set the box right. Unfortunately this is a proprietary value because each map provider has different zoom levels.
  @BuiltValueField(wireName: r'zoom_level')
  int? get zoomLevel;

  /// If the transaction has attachments.
  @BuiltValueField(wireName: r'has_attachments')
  bool? get hasAttachments;

  TransactionSplit._();

  factory TransactionSplit([void updates(TransactionSplitBuilder b)]) = _$TransactionSplit;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(TransactionSplitBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<TransactionSplit> get serializer => _$TransactionSplitSerializer();
}

class _$TransactionSplitSerializer implements PrimitiveSerializer<TransactionSplit> {
  @override
  final Iterable<Type> types = const [TransactionSplit, _$TransactionSplit];

  @override
  final String wireName = r'TransactionSplit';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    TransactionSplit object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.user != null) {
      yield r'user';
      yield serializers.serialize(
        object.user,
        specifiedType: const FullType(String),
      );
    }
    if (object.transactionJournalId != null) {
      yield r'transaction_journal_id';
      yield serializers.serialize(
        object.transactionJournalId,
        specifiedType: const FullType(String),
      );
    }
    yield r'type';
    yield serializers.serialize(
      object.type,
      specifiedType: const FullType(TransactionTypeProperty),
    );
    yield r'date';
    yield serializers.serialize(
      object.date,
      specifiedType: const FullType(DateTime),
    );
    if (object.order != null) {
      yield r'order';
      yield serializers.serialize(
        object.order,
        specifiedType: const FullType.nullable(int),
      );
    }
    if (object.objectHasCurrencySetting != null) {
      yield r'object_has_currency_setting';
      yield serializers.serialize(
        object.objectHasCurrencySetting,
        specifiedType: const FullType(bool),
      );
    }
    if (object.currencyId != null) {
      yield r'currency_id';
      yield serializers.serialize(
        object.currencyId,
        specifiedType: const FullType(String),
      );
    }
    if (object.currencyCode != null) {
      yield r'currency_code';
      yield serializers.serialize(
        object.currencyCode,
        specifiedType: const FullType(String),
      );
    }
    if (object.currencySymbol != null) {
      yield r'currency_symbol';
      yield serializers.serialize(
        object.currencySymbol,
        specifiedType: const FullType(String),
      );
    }
    if (object.currencyName != null) {
      yield r'currency_name';
      yield serializers.serialize(
        object.currencyName,
        specifiedType: const FullType(String),
      );
    }
    if (object.currencyDecimalPlaces != null) {
      yield r'currency_decimal_places';
      yield serializers.serialize(
        object.currencyDecimalPlaces,
        specifiedType: const FullType(int),
      );
    }
    if (object.foreignCurrencyId != null) {
      yield r'foreign_currency_id';
      yield serializers.serialize(
        object.foreignCurrencyId,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.foreignCurrencyCode != null) {
      yield r'foreign_currency_code';
      yield serializers.serialize(
        object.foreignCurrencyCode,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.foreignCurrencySymbol != null) {
      yield r'foreign_currency_symbol';
      yield serializers.serialize(
        object.foreignCurrencySymbol,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.foreignCurrencyDecimalPlaces != null) {
      yield r'foreign_currency_decimal_places';
      yield serializers.serialize(
        object.foreignCurrencyDecimalPlaces,
        specifiedType: const FullType.nullable(int),
      );
    }
    if (object.primaryCurrencyId != null) {
      yield r'primary_currency_id';
      yield serializers.serialize(
        object.primaryCurrencyId,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.primaryCurrencyCode != null) {
      yield r'primary_currency_code';
      yield serializers.serialize(
        object.primaryCurrencyCode,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.primaryCurrencySymbol != null) {
      yield r'primary_currency_symbol';
      yield serializers.serialize(
        object.primaryCurrencySymbol,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.primaryCurrencyDecimalPlaces != null) {
      yield r'primary_currency_decimal_places';
      yield serializers.serialize(
        object.primaryCurrencyDecimalPlaces,
        specifiedType: const FullType.nullable(int),
      );
    }
    yield r'amount';
    yield serializers.serialize(
      object.amount,
      specifiedType: const FullType(String),
    );
    if (object.pcAmount != null) {
      yield r'pc_amount';
      yield serializers.serialize(
        object.pcAmount,
        specifiedType: const FullType(String),
      );
    }
    if (object.foreignAmount != null) {
      yield r'foreign_amount';
      yield serializers.serialize(
        object.foreignAmount,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.pcForeignAmount != null) {
      yield r'pc_foreign_amount';
      yield serializers.serialize(
        object.pcForeignAmount,
        specifiedType: const FullType(String),
      );
    }
    if (object.sourceBalanceAfter != null) {
      yield r'source_balance_after';
      yield serializers.serialize(
        object.sourceBalanceAfter,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.pcSourceBalanceAfter != null) {
      yield r'pc_source_balance_after';
      yield serializers.serialize(
        object.pcSourceBalanceAfter,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.destinationBalanceAfter != null) {
      yield r'destination_balance_after';
      yield serializers.serialize(
        object.destinationBalanceAfter,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.pcDestinationBalanceAfter != null) {
      yield r'pc_destination_balance_after';
      yield serializers.serialize(
        object.pcDestinationBalanceAfter,
        specifiedType: const FullType.nullable(String),
      );
    }
    yield r'description';
    yield serializers.serialize(
      object.description,
      specifiedType: const FullType(String),
    );
    yield r'source_id';
    yield object.sourceId == null ? null : serializers.serialize(
      object.sourceId,
      specifiedType: const FullType.nullable(String),
    );
    if (object.sourceName != null) {
      yield r'source_name';
      yield serializers.serialize(
        object.sourceName,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.sourceIban != null) {
      yield r'source_iban';
      yield serializers.serialize(
        object.sourceIban,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.sourceType != null) {
      yield r'source_type';
      yield serializers.serialize(
        object.sourceType,
        specifiedType: const FullType(AccountTypeProperty),
      );
    }
    yield r'destination_id';
    yield object.destinationId == null ? null : serializers.serialize(
      object.destinationId,
      specifiedType: const FullType.nullable(String),
    );
    if (object.destinationName != null) {
      yield r'destination_name';
      yield serializers.serialize(
        object.destinationName,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.destinationIban != null) {
      yield r'destination_iban';
      yield serializers.serialize(
        object.destinationIban,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.destinationType != null) {
      yield r'destination_type';
      yield serializers.serialize(
        object.destinationType,
        specifiedType: const FullType(AccountTypeProperty),
      );
    }
    if (object.budgetId != null) {
      yield r'budget_id';
      yield serializers.serialize(
        object.budgetId,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.budgetName != null) {
      yield r'budget_name';
      yield serializers.serialize(
        object.budgetName,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.categoryId != null) {
      yield r'category_id';
      yield serializers.serialize(
        object.categoryId,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.categoryName != null) {
      yield r'category_name';
      yield serializers.serialize(
        object.categoryName,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.billId != null) {
      yield r'bill_id';
      yield serializers.serialize(
        object.billId,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.billName != null) {
      yield r'bill_name';
      yield serializers.serialize(
        object.billName,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.subscriptionId != null) {
      yield r'subscription_id';
      yield serializers.serialize(
        object.subscriptionId,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.subscriptionName != null) {
      yield r'subscription_name';
      yield serializers.serialize(
        object.subscriptionName,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.reconciled != null) {
      yield r'reconciled';
      yield serializers.serialize(
        object.reconciled,
        specifiedType: const FullType(bool),
      );
    }
    if (object.notes != null) {
      yield r'notes';
      yield serializers.serialize(
        object.notes,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.tags != null) {
      yield r'tags';
      yield serializers.serialize(
        object.tags,
        specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
      );
    }
    if (object.internalReference != null) {
      yield r'internal_reference';
      yield serializers.serialize(
        object.internalReference,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.externalId != null) {
      yield r'external_id';
      yield serializers.serialize(
        object.externalId,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.externalUrl != null) {
      yield r'external_url';
      yield serializers.serialize(
        object.externalUrl,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.originalSource != null) {
      yield r'original_source';
      yield serializers.serialize(
        object.originalSource,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.recurrenceId != null) {
      yield r'recurrence_id';
      yield serializers.serialize(
        object.recurrenceId,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.recurrenceTotal != null) {
      yield r'recurrence_total';
      yield serializers.serialize(
        object.recurrenceTotal,
        specifiedType: const FullType.nullable(int),
      );
    }
    if (object.recurrenceCount != null) {
      yield r'recurrence_count';
      yield serializers.serialize(
        object.recurrenceCount,
        specifiedType: const FullType.nullable(int),
      );
    }
    if (object.importHashV2 != null) {
      yield r'import_hash_v2';
      yield serializers.serialize(
        object.importHashV2,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.sepaCc != null) {
      yield r'sepa_cc';
      yield serializers.serialize(
        object.sepaCc,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.sepaCtOp != null) {
      yield r'sepa_ct_op';
      yield serializers.serialize(
        object.sepaCtOp,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.sepaCtId != null) {
      yield r'sepa_ct_id';
      yield serializers.serialize(
        object.sepaCtId,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.sepaDb != null) {
      yield r'sepa_db';
      yield serializers.serialize(
        object.sepaDb,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.sepaCountry != null) {
      yield r'sepa_country';
      yield serializers.serialize(
        object.sepaCountry,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.sepaEp != null) {
      yield r'sepa_ep';
      yield serializers.serialize(
        object.sepaEp,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.sepaCi != null) {
      yield r'sepa_ci';
      yield serializers.serialize(
        object.sepaCi,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.sepaBatchId != null) {
      yield r'sepa_batch_id';
      yield serializers.serialize(
        object.sepaBatchId,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.interestDate != null) {
      yield r'interest_date';
      yield serializers.serialize(
        object.interestDate,
        specifiedType: const FullType.nullable(DateTime),
      );
    }
    if (object.bookDate != null) {
      yield r'book_date';
      yield serializers.serialize(
        object.bookDate,
        specifiedType: const FullType.nullable(DateTime),
      );
    }
    if (object.processDate != null) {
      yield r'process_date';
      yield serializers.serialize(
        object.processDate,
        specifiedType: const FullType.nullable(DateTime),
      );
    }
    if (object.dueDate != null) {
      yield r'due_date';
      yield serializers.serialize(
        object.dueDate,
        specifiedType: const FullType.nullable(DateTime),
      );
    }
    if (object.paymentDate != null) {
      yield r'payment_date';
      yield serializers.serialize(
        object.paymentDate,
        specifiedType: const FullType.nullable(DateTime),
      );
    }
    if (object.invoiceDate != null) {
      yield r'invoice_date';
      yield serializers.serialize(
        object.invoiceDate,
        specifiedType: const FullType.nullable(DateTime),
      );
    }
    if (object.latitude != null) {
      yield r'latitude';
      yield serializers.serialize(
        object.latitude,
        specifiedType: const FullType.nullable(double),
      );
    }
    if (object.longitude != null) {
      yield r'longitude';
      yield serializers.serialize(
        object.longitude,
        specifiedType: const FullType.nullable(double),
      );
    }
    if (object.zoomLevel != null) {
      yield r'zoom_level';
      yield serializers.serialize(
        object.zoomLevel,
        specifiedType: const FullType.nullable(int),
      );
    }
    if (object.hasAttachments != null) {
      yield r'has_attachments';
      yield serializers.serialize(
        object.hasAttachments,
        specifiedType: const FullType(bool),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    TransactionSplit object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required TransactionSplitBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'user':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.user = valueDes;
          break;
        case r'transaction_journal_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.transactionJournalId = valueDes;
          break;
        case r'type':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(TransactionTypeProperty),
          ) as TransactionTypeProperty;
          result.type = valueDes;
          break;
        case r'date':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DateTime),
          ) as DateTime;
          result.date = valueDes;
          break;
        case r'order':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.order = valueDes;
          break;
        case r'object_has_currency_setting':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.objectHasCurrencySetting = valueDes;
          break;
        case r'currency_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.currencyId = valueDes;
          break;
        case r'currency_code':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.currencyCode = valueDes;
          break;
        case r'currency_symbol':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.currencySymbol = valueDes;
          break;
        case r'currency_name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.currencyName = valueDes;
          break;
        case r'currency_decimal_places':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.currencyDecimalPlaces = valueDes;
          break;
        case r'foreign_currency_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.foreignCurrencyId = valueDes;
          break;
        case r'foreign_currency_code':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.foreignCurrencyCode = valueDes;
          break;
        case r'foreign_currency_symbol':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.foreignCurrencySymbol = valueDes;
          break;
        case r'foreign_currency_decimal_places':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.foreignCurrencyDecimalPlaces = valueDes;
          break;
        case r'primary_currency_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.primaryCurrencyId = valueDes;
          break;
        case r'primary_currency_code':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.primaryCurrencyCode = valueDes;
          break;
        case r'primary_currency_symbol':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.primaryCurrencySymbol = valueDes;
          break;
        case r'primary_currency_decimal_places':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.primaryCurrencyDecimalPlaces = valueDes;
          break;
        case r'amount':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.amount = valueDes;
          break;
        case r'pc_amount':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.pcAmount = valueDes;
          break;
        case r'foreign_amount':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.foreignAmount = valueDes;
          break;
        case r'pc_foreign_amount':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.pcForeignAmount = valueDes;
          break;
        case r'source_balance_after':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.sourceBalanceAfter = valueDes;
          break;
        case r'pc_source_balance_after':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.pcSourceBalanceAfter = valueDes;
          break;
        case r'destination_balance_after':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.destinationBalanceAfter = valueDes;
          break;
        case r'pc_destination_balance_after':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.pcDestinationBalanceAfter = valueDes;
          break;
        case r'description':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.description = valueDes;
          break;
        case r'source_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.sourceId = valueDes;
          break;
        case r'source_name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.sourceName = valueDes;
          break;
        case r'source_iban':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.sourceIban = valueDes;
          break;
        case r'source_type':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(AccountTypeProperty),
          ) as AccountTypeProperty?;
          if (valueDes == null) continue;
          result.sourceType = valueDes;
          break;
        case r'destination_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.destinationId = valueDes;
          break;
        case r'destination_name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.destinationName = valueDes;
          break;
        case r'destination_iban':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.destinationIban = valueDes;
          break;
        case r'destination_type':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(AccountTypeProperty),
          ) as AccountTypeProperty?;
          if (valueDes == null) continue;
          result.destinationType = valueDes;
          break;
        case r'budget_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.budgetId = valueDes;
          break;
        case r'budget_name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.budgetName = valueDes;
          break;
        case r'category_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.categoryId = valueDes;
          break;
        case r'category_name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.categoryName = valueDes;
          break;
        case r'bill_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.billId = valueDes;
          break;
        case r'bill_name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.billName = valueDes;
          break;
        case r'subscription_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.subscriptionId = valueDes;
          break;
        case r'subscription_name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.subscriptionName = valueDes;
          break;
        case r'reconciled':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.reconciled = valueDes;
          break;
        case r'notes':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.notes = valueDes;
          break;
        case r'tags':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
          ) as BuiltList<String>?;
          if (valueDes == null) continue;
          result.tags.replace(valueDes);
          break;
        case r'internal_reference':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.internalReference = valueDes;
          break;
        case r'external_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.externalId = valueDes;
          break;
        case r'external_url':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.externalUrl = valueDes;
          break;
        case r'original_source':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.originalSource = valueDes;
          break;
        case r'recurrence_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.recurrenceId = valueDes;
          break;
        case r'recurrence_total':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.recurrenceTotal = valueDes;
          break;
        case r'recurrence_count':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.recurrenceCount = valueDes;
          break;
        case r'import_hash_v2':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.importHashV2 = valueDes;
          break;
        case r'sepa_cc':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.sepaCc = valueDes;
          break;
        case r'sepa_ct_op':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.sepaCtOp = valueDes;
          break;
        case r'sepa_ct_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.sepaCtId = valueDes;
          break;
        case r'sepa_db':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.sepaDb = valueDes;
          break;
        case r'sepa_country':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.sepaCountry = valueDes;
          break;
        case r'sepa_ep':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.sepaEp = valueDes;
          break;
        case r'sepa_ci':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.sepaCi = valueDes;
          break;
        case r'sepa_batch_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.sepaBatchId = valueDes;
          break;
        case r'interest_date':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DateTime),
          ) as DateTime?;
          if (valueDes == null) continue;
          result.interestDate = valueDes;
          break;
        case r'book_date':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DateTime),
          ) as DateTime?;
          if (valueDes == null) continue;
          result.bookDate = valueDes;
          break;
        case r'process_date':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DateTime),
          ) as DateTime?;
          if (valueDes == null) continue;
          result.processDate = valueDes;
          break;
        case r'due_date':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DateTime),
          ) as DateTime?;
          if (valueDes == null) continue;
          result.dueDate = valueDes;
          break;
        case r'payment_date':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DateTime),
          ) as DateTime?;
          if (valueDes == null) continue;
          result.paymentDate = valueDes;
          break;
        case r'invoice_date':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DateTime),
          ) as DateTime?;
          if (valueDes == null) continue;
          result.invoiceDate = valueDes;
          break;
        case r'latitude':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(double),
          ) as double?;
          if (valueDes == null) continue;
          result.latitude = valueDes;
          break;
        case r'longitude':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(double),
          ) as double?;
          if (valueDes == null) continue;
          result.longitude = valueDes;
          break;
        case r'zoom_level':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.zoomLevel = valueDes;
          break;
        case r'has_attachments':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.hasAttachments = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  TransactionSplit deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = TransactionSplitBuilder();
    final serializedList = (serialized as Iterable<Object?>).toList();
    final unhandled = <Object?>[];
    _deserializeProperties(
      serializers,
      serialized,
      specifiedType: specifiedType,
      serializedList: serializedList,
      unhandled: unhandled,
      result: result,
    );
    return result.build();
  }
}

