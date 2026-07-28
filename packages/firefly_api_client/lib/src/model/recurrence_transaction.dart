//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:firefly_api_client/src/model/account_type_property.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'recurrence_transaction.g.dart';

/// RecurrenceTransaction
///
/// Properties:
/// * [id] 
/// * [description] 
/// * [objectHasCurrencySetting] - Indicates whether the object has a currency setting. If false, the object uses the administration's primary currency.
/// * [currencyId] - The currency ID of the currency associated with this object.
/// * [currencyName] - The currency name of the currency associated with this object.
/// * [currencyCode] - The currency code of the currency associated with this object.
/// * [currencySymbol] 
/// * [currencyDecimalPlaces] 
/// * [primaryCurrencyId] - The currency ID of the administration's primary currency.
/// * [primaryCurrencyName] - The currency name of the administration's primary currency.
/// * [primaryCurrencyCode] - The currency code of the administration's primary currency.
/// * [primaryCurrencySymbol] - The currency symbol of the administration's primary currency.
/// * [primaryCurrencyDecimalPlaces] - The currency decimal places of the administration's primary currency.
/// * [amount] - Amount of the transaction.
/// * [pcAmount] - Amount of the transaction in primary currency.
/// * [foreignAmount] - Foreign amount of the transaction.
/// * [pcForeignAmount] - Foreign amount of the transaction.
/// * [foreignCurrencyId] 
/// * [foreignCurrencyName] 
/// * [foreignCurrencyCode] 
/// * [foreignCurrencySymbol] 
/// * [foreignCurrencyDecimalPlaces] - Number of decimals in the currency
/// * [budgetId] - The budget ID for this transaction.
/// * [budgetName] - The name of the budget to be used. If the budget name is unknown, the ID will be used or the value will be ignored.
/// * [categoryId] - Category ID for this transaction.
/// * [categoryName] - Category name for this transaction.
/// * [sourceId] - ID of the source account. Submit either this or source_name.
/// * [sourceName] - Name of the source account. Submit either this or source_id.
/// * [sourceIban] 
/// * [sourceType] 
/// * [destinationId] - ID of the destination account. Submit either this or destination_name.
/// * [destinationName] - Name of the destination account. Submit either this or destination_id.
/// * [destinationIban] 
/// * [destinationType] 
/// * [tags] - Array of tags.
/// * [piggyBankId] 
/// * [piggyBankName] 
/// * [subscriptionId] 
/// * [subscriptionName] 
@BuiltValue()
abstract class RecurrenceTransaction implements Built<RecurrenceTransaction, RecurrenceTransactionBuilder> {
  @BuiltValueField(wireName: r'id')
  String? get id;

  @BuiltValueField(wireName: r'description')
  String get description;

  /// Indicates whether the object has a currency setting. If false, the object uses the administration's primary currency.
  @BuiltValueField(wireName: r'object_has_currency_setting')
  bool? get objectHasCurrencySetting;

  /// The currency ID of the currency associated with this object.
  @BuiltValueField(wireName: r'currency_id')
  String? get currencyId;

  /// The currency name of the currency associated with this object.
  @BuiltValueField(wireName: r'currency_name')
  String? get currencyName;

  /// The currency code of the currency associated with this object.
  @BuiltValueField(wireName: r'currency_code')
  String? get currencyCode;

  @BuiltValueField(wireName: r'currency_symbol')
  String? get currencySymbol;

  @BuiltValueField(wireName: r'currency_decimal_places')
  int? get currencyDecimalPlaces;

  /// The currency ID of the administration's primary currency.
  @BuiltValueField(wireName: r'primary_currency_id')
  String? get primaryCurrencyId;

  /// The currency name of the administration's primary currency.
  @BuiltValueField(wireName: r'primary_currency_name')
  String? get primaryCurrencyName;

  /// The currency code of the administration's primary currency.
  @BuiltValueField(wireName: r'primary_currency_code')
  String? get primaryCurrencyCode;

  /// The currency symbol of the administration's primary currency.
  @BuiltValueField(wireName: r'primary_currency_symbol')
  String? get primaryCurrencySymbol;

  /// The currency decimal places of the administration's primary currency.
  @BuiltValueField(wireName: r'primary_currency_decimal_places')
  int? get primaryCurrencyDecimalPlaces;

  /// Amount of the transaction.
  @BuiltValueField(wireName: r'amount')
  String get amount;

  /// Amount of the transaction in primary currency.
  @BuiltValueField(wireName: r'pc_amount')
  String? get pcAmount;

  /// Foreign amount of the transaction.
  @BuiltValueField(wireName: r'foreign_amount')
  String? get foreignAmount;

  /// Foreign amount of the transaction.
  @BuiltValueField(wireName: r'pc_foreign_amount')
  String? get pcForeignAmount;

  @BuiltValueField(wireName: r'foreign_currency_id')
  String? get foreignCurrencyId;

  @BuiltValueField(wireName: r'foreign_currency_name')
  String? get foreignCurrencyName;

  @BuiltValueField(wireName: r'foreign_currency_code')
  String? get foreignCurrencyCode;

  @BuiltValueField(wireName: r'foreign_currency_symbol')
  String? get foreignCurrencySymbol;

  /// Number of decimals in the currency
  @BuiltValueField(wireName: r'foreign_currency_decimal_places')
  int? get foreignCurrencyDecimalPlaces;

  /// The budget ID for this transaction.
  @BuiltValueField(wireName: r'budget_id')
  String? get budgetId;

  /// The name of the budget to be used. If the budget name is unknown, the ID will be used or the value will be ignored.
  @BuiltValueField(wireName: r'budget_name')
  String? get budgetName;

  /// Category ID for this transaction.
  @BuiltValueField(wireName: r'category_id')
  String? get categoryId;

  /// Category name for this transaction.
  @BuiltValueField(wireName: r'category_name')
  String? get categoryName;

  /// ID of the source account. Submit either this or source_name.
  @BuiltValueField(wireName: r'source_id')
  String? get sourceId;

  /// Name of the source account. Submit either this or source_id.
  @BuiltValueField(wireName: r'source_name')
  String? get sourceName;

  @BuiltValueField(wireName: r'source_iban')
  String? get sourceIban;

  @BuiltValueField(wireName: r'source_type')
  AccountTypeProperty? get sourceType;
  // enum sourceTypeEnum {  Default account,  Cash account,  Asset account,  Expense account,  Revenue account,  Initial balance account,  Beneficiary account,  Import account,  Reconciliation account,  Loan,  Debt,  Mortgage,  };

  /// ID of the destination account. Submit either this or destination_name.
  @BuiltValueField(wireName: r'destination_id')
  String? get destinationId;

  /// Name of the destination account. Submit either this or destination_id.
  @BuiltValueField(wireName: r'destination_name')
  String? get destinationName;

  @BuiltValueField(wireName: r'destination_iban')
  String? get destinationIban;

  @BuiltValueField(wireName: r'destination_type')
  AccountTypeProperty? get destinationType;
  // enum destinationTypeEnum {  Default account,  Cash account,  Asset account,  Expense account,  Revenue account,  Initial balance account,  Beneficiary account,  Import account,  Reconciliation account,  Loan,  Debt,  Mortgage,  };

  /// Array of tags.
  @BuiltValueField(wireName: r'tags')
  BuiltList<String>? get tags;

  @BuiltValueField(wireName: r'piggy_bank_id')
  String? get piggyBankId;

  @BuiltValueField(wireName: r'piggy_bank_name')
  String? get piggyBankName;

  @BuiltValueField(wireName: r'subscription_id')
  String? get subscriptionId;

  @BuiltValueField(wireName: r'subscription_name')
  String? get subscriptionName;

  RecurrenceTransaction._();

  factory RecurrenceTransaction([void updates(RecurrenceTransactionBuilder b)]) = _$RecurrenceTransaction;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(RecurrenceTransactionBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<RecurrenceTransaction> get serializer => _$RecurrenceTransactionSerializer();
}

class _$RecurrenceTransactionSerializer implements PrimitiveSerializer<RecurrenceTransaction> {
  @override
  final Iterable<Type> types = const [RecurrenceTransaction, _$RecurrenceTransaction];

  @override
  final String wireName = r'RecurrenceTransaction';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    RecurrenceTransaction object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.id != null) {
      yield r'id';
      yield serializers.serialize(
        object.id,
        specifiedType: const FullType(String),
      );
    }
    yield r'description';
    yield serializers.serialize(
      object.description,
      specifiedType: const FullType(String),
    );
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
    if (object.currencyName != null) {
      yield r'currency_name';
      yield serializers.serialize(
        object.currencyName,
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
    if (object.currencyDecimalPlaces != null) {
      yield r'currency_decimal_places';
      yield serializers.serialize(
        object.currencyDecimalPlaces,
        specifiedType: const FullType(int),
      );
    }
    if (object.primaryCurrencyId != null) {
      yield r'primary_currency_id';
      yield serializers.serialize(
        object.primaryCurrencyId,
        specifiedType: const FullType(String),
      );
    }
    if (object.primaryCurrencyName != null) {
      yield r'primary_currency_name';
      yield serializers.serialize(
        object.primaryCurrencyName,
        specifiedType: const FullType(String),
      );
    }
    if (object.primaryCurrencyCode != null) {
      yield r'primary_currency_code';
      yield serializers.serialize(
        object.primaryCurrencyCode,
        specifiedType: const FullType(String),
      );
    }
    if (object.primaryCurrencySymbol != null) {
      yield r'primary_currency_symbol';
      yield serializers.serialize(
        object.primaryCurrencySymbol,
        specifiedType: const FullType(String),
      );
    }
    if (object.primaryCurrencyDecimalPlaces != null) {
      yield r'primary_currency_decimal_places';
      yield serializers.serialize(
        object.primaryCurrencyDecimalPlaces,
        specifiedType: const FullType(int),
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
    if (object.foreignCurrencyName != null) {
      yield r'foreign_currency_name';
      yield serializers.serialize(
        object.foreignCurrencyName,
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
    if (object.budgetId != null) {
      yield r'budget_id';
      yield serializers.serialize(
        object.budgetId,
        specifiedType: const FullType(String),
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
        specifiedType: const FullType(String),
      );
    }
    if (object.categoryName != null) {
      yield r'category_name';
      yield serializers.serialize(
        object.categoryName,
        specifiedType: const FullType(String),
      );
    }
    if (object.sourceId != null) {
      yield r'source_id';
      yield serializers.serialize(
        object.sourceId,
        specifiedType: const FullType(String),
      );
    }
    if (object.sourceName != null) {
      yield r'source_name';
      yield serializers.serialize(
        object.sourceName,
        specifiedType: const FullType(String),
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
    if (object.destinationId != null) {
      yield r'destination_id';
      yield serializers.serialize(
        object.destinationId,
        specifiedType: const FullType(String),
      );
    }
    if (object.destinationName != null) {
      yield r'destination_name';
      yield serializers.serialize(
        object.destinationName,
        specifiedType: const FullType(String),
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
    if (object.tags != null) {
      yield r'tags';
      yield serializers.serialize(
        object.tags,
        specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
      );
    }
    if (object.piggyBankId != null) {
      yield r'piggy_bank_id';
      yield serializers.serialize(
        object.piggyBankId,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.piggyBankName != null) {
      yield r'piggy_bank_name';
      yield serializers.serialize(
        object.piggyBankName,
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
  }

  @override
  Object serialize(
    Serializers serializers,
    RecurrenceTransaction object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required RecurrenceTransactionBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.id = valueDes;
          break;
        case r'description':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.description = valueDes;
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
        case r'currency_name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.currencyName = valueDes;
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
        case r'currency_decimal_places':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.currencyDecimalPlaces = valueDes;
          break;
        case r'primary_currency_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.primaryCurrencyId = valueDes;
          break;
        case r'primary_currency_name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.primaryCurrencyName = valueDes;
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
        case r'foreign_currency_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.foreignCurrencyId = valueDes;
          break;
        case r'foreign_currency_name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.foreignCurrencyName = valueDes;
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
        case r'tags':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
          ) as BuiltList<String>?;
          if (valueDes == null) continue;
          result.tags.replace(valueDes);
          break;
        case r'piggy_bank_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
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
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  RecurrenceTransaction deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = RecurrenceTransactionBuilder();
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

