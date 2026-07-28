//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:firefly_api_client/src/model/transaction_type_property.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'transaction_split_store.g.dart';

/// TransactionSplitStore
///
/// Properties:
/// * [type] 
/// * [date] - Date of the transaction
/// * [amount] - Amount of the transaction.
/// * [description] - Description of the transaction.
/// * [order] - Order of this entry in the list of transactions.
/// * [currencyId] - Currency ID. Default is the source account's currency, or the user's financial administration's currency. The value you submit may be overruled by the source or destination account.
/// * [currencyCode] - Currency code. Default is the source account's currency, or the user's financial administration's primary currency. The value you submit may be overruled by the source or destination account.
/// * [foreignAmount] - The amount in a foreign currency.
/// * [foreignCurrencyId] - Currency ID of the foreign currency. Default is null. Is required when you submit a foreign amount.
/// * [foreignCurrencyCode] - Currency code of the foreign currency. Default is NULL. Can be used instead of the foreign_currency_id, but this or the ID is required when submitting a foreign amount.
/// * [budgetId] - The budget ID for this transaction.
/// * [budgetName] - The name of the budget to be used. If the budget name is unknown, the ID will be used or the value will be ignored.
/// * [categoryId] - The category ID for this transaction.
/// * [categoryName] - The name of the category to be used. If the category is unknown, it will be created. If the ID and the name point to different categories, the ID overrules the name.
/// * [sourceId] - ID of the source account. For a withdrawal or a transfer, this must always be an asset account. For deposits, this must be a revenue account.
/// * [sourceName] - Name of the source account. For a withdrawal or a transfer, this must always be an asset account. For deposits, this must be a revenue account. Can be used instead of the source_id. If the transaction is a deposit, the source_name can be filled in freely: the account will be created based on the name.
/// * [destinationId] - ID of the destination account. For a deposit or a transfer, this must always be an asset account. For withdrawals this must be an expense account.
/// * [destinationName] - Name of the destination account. You can submit the name instead of the ID. For everything except transfers, the account will be auto-generated if unknown, so submitting a name is enough.
/// * [reconciled] - If the transaction has been reconciled already. When you set this, the amount can no longer be edited by the user.
/// * [piggyBankId] - Optional. Use either this or the piggy_bank_name
/// * [piggyBankName] - Optional. Use either this or the piggy_bank_id
/// * [billId] - Optional. Use either this or the bill_name
/// * [billName] - Optional. Use either this or the bill_id
/// * [tags] - Array of tags.
/// * [notes] 
/// * [internalReference] - Reference to internal reference of other systems.
/// * [externalId] - Reference to external ID in other systems.
/// * [externalUrl] - External, custom URL for this transaction.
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
@BuiltValue()
abstract class TransactionSplitStore implements Built<TransactionSplitStore, TransactionSplitStoreBuilder> {
  @BuiltValueField(wireName: r'type')
  TransactionTypeProperty get type;
  // enum typeEnum {  withdrawal,  deposit,  transfer,  reconciliation,  opening balance,  };

  /// Date of the transaction
  @BuiltValueField(wireName: r'date')
  DateTime get date;

  /// Amount of the transaction.
  @BuiltValueField(wireName: r'amount')
  String get amount;

  /// Description of the transaction.
  @BuiltValueField(wireName: r'description')
  String get description;

  /// Order of this entry in the list of transactions.
  @BuiltValueField(wireName: r'order')
  int? get order;

  /// Currency ID. Default is the source account's currency, or the user's financial administration's currency. The value you submit may be overruled by the source or destination account.
  @BuiltValueField(wireName: r'currency_id')
  String? get currencyId;

  /// Currency code. Default is the source account's currency, or the user's financial administration's primary currency. The value you submit may be overruled by the source or destination account.
  @BuiltValueField(wireName: r'currency_code')
  String? get currencyCode;

  /// The amount in a foreign currency.
  @BuiltValueField(wireName: r'foreign_amount')
  String? get foreignAmount;

  /// Currency ID of the foreign currency. Default is null. Is required when you submit a foreign amount.
  @BuiltValueField(wireName: r'foreign_currency_id')
  String? get foreignCurrencyId;

  /// Currency code of the foreign currency. Default is NULL. Can be used instead of the foreign_currency_id, but this or the ID is required when submitting a foreign amount.
  @BuiltValueField(wireName: r'foreign_currency_code')
  String? get foreignCurrencyCode;

  /// The budget ID for this transaction.
  @BuiltValueField(wireName: r'budget_id')
  String? get budgetId;

  /// The name of the budget to be used. If the budget name is unknown, the ID will be used or the value will be ignored.
  @BuiltValueField(wireName: r'budget_name')
  String? get budgetName;

  /// The category ID for this transaction.
  @BuiltValueField(wireName: r'category_id')
  String? get categoryId;

  /// The name of the category to be used. If the category is unknown, it will be created. If the ID and the name point to different categories, the ID overrules the name.
  @BuiltValueField(wireName: r'category_name')
  String? get categoryName;

  /// ID of the source account. For a withdrawal or a transfer, this must always be an asset account. For deposits, this must be a revenue account.
  @BuiltValueField(wireName: r'source_id')
  String? get sourceId;

  /// Name of the source account. For a withdrawal or a transfer, this must always be an asset account. For deposits, this must be a revenue account. Can be used instead of the source_id. If the transaction is a deposit, the source_name can be filled in freely: the account will be created based on the name.
  @BuiltValueField(wireName: r'source_name')
  String? get sourceName;

  /// ID of the destination account. For a deposit or a transfer, this must always be an asset account. For withdrawals this must be an expense account.
  @BuiltValueField(wireName: r'destination_id')
  String? get destinationId;

  /// Name of the destination account. You can submit the name instead of the ID. For everything except transfers, the account will be auto-generated if unknown, so submitting a name is enough.
  @BuiltValueField(wireName: r'destination_name')
  String? get destinationName;

  /// If the transaction has been reconciled already. When you set this, the amount can no longer be edited by the user.
  @BuiltValueField(wireName: r'reconciled')
  bool? get reconciled;

  /// Optional. Use either this or the piggy_bank_name
  @BuiltValueField(wireName: r'piggy_bank_id')
  int? get piggyBankId;

  /// Optional. Use either this or the piggy_bank_id
  @BuiltValueField(wireName: r'piggy_bank_name')
  String? get piggyBankName;

  /// Optional. Use either this or the bill_name
  @BuiltValueField(wireName: r'bill_id')
  String? get billId;

  /// Optional. Use either this or the bill_id
  @BuiltValueField(wireName: r'bill_name')
  String? get billName;

  /// Array of tags.
  @BuiltValueField(wireName: r'tags')
  BuiltList<String>? get tags;

  @BuiltValueField(wireName: r'notes')
  String? get notes;

  /// Reference to internal reference of other systems.
  @BuiltValueField(wireName: r'internal_reference')
  String? get internalReference;

  /// Reference to external ID in other systems.
  @BuiltValueField(wireName: r'external_id')
  String? get externalId;

  /// External, custom URL for this transaction.
  @BuiltValueField(wireName: r'external_url')
  String? get externalUrl;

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

  TransactionSplitStore._();

  factory TransactionSplitStore([void updates(TransactionSplitStoreBuilder b)]) = _$TransactionSplitStore;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(TransactionSplitStoreBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<TransactionSplitStore> get serializer => _$TransactionSplitStoreSerializer();
}

class _$TransactionSplitStoreSerializer implements PrimitiveSerializer<TransactionSplitStore> {
  @override
  final Iterable<Type> types = const [TransactionSplitStore, _$TransactionSplitStore];

  @override
  final String wireName = r'TransactionSplitStore';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    TransactionSplitStore object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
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
    yield r'amount';
    yield serializers.serialize(
      object.amount,
      specifiedType: const FullType(String),
    );
    yield r'description';
    yield serializers.serialize(
      object.description,
      specifiedType: const FullType(String),
    );
    if (object.order != null) {
      yield r'order';
      yield serializers.serialize(
        object.order,
        specifiedType: const FullType.nullable(int),
      );
    }
    if (object.currencyId != null) {
      yield r'currency_id';
      yield serializers.serialize(
        object.currencyId,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.currencyCode != null) {
      yield r'currency_code';
      yield serializers.serialize(
        object.currencyCode,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.foreignAmount != null) {
      yield r'foreign_amount';
      yield serializers.serialize(
        object.foreignAmount,
        specifiedType: const FullType.nullable(String),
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
    if (object.sourceId != null) {
      yield r'source_id';
      yield serializers.serialize(
        object.sourceId,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.sourceName != null) {
      yield r'source_name';
      yield serializers.serialize(
        object.sourceName,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.destinationId != null) {
      yield r'destination_id';
      yield serializers.serialize(
        object.destinationId,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.destinationName != null) {
      yield r'destination_name';
      yield serializers.serialize(
        object.destinationName,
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
    if (object.piggyBankId != null) {
      yield r'piggy_bank_id';
      yield serializers.serialize(
        object.piggyBankId,
        specifiedType: const FullType.nullable(int),
      );
    }
    if (object.piggyBankName != null) {
      yield r'piggy_bank_name';
      yield serializers.serialize(
        object.piggyBankName,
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
    if (object.tags != null) {
      yield r'tags';
      yield serializers.serialize(
        object.tags,
        specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
      );
    }
    if (object.notes != null) {
      yield r'notes';
      yield serializers.serialize(
        object.notes,
        specifiedType: const FullType.nullable(String),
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
  }

  @override
  Object serialize(
    Serializers serializers,
    TransactionSplitStore object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required TransactionSplitStoreBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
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
        case r'amount':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.amount = valueDes;
          break;
        case r'description':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.description = valueDes;
          break;
        case r'order':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.order = valueDes;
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
        case r'foreign_amount':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.foreignAmount = valueDes;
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
        case r'reconciled':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.reconciled = valueDes;
          break;
        case r'piggy_bank_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.piggyBankId = valueDes;
          break;
        case r'piggy_bank_name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.piggyBankName = valueDes;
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
        case r'tags':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
          ) as BuiltList<String>?;
          if (valueDes == null) continue;
          result.tags.replace(valueDes);
          break;
        case r'notes':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.notes = valueDes;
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
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  TransactionSplitStore deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = TransactionSplitStoreBuilder();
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

