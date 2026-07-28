//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'recurrence_transaction_store.g.dart';

/// RecurrenceTransactionStore
///
/// Properties:
/// * [description] 
/// * [amount] - Amount of the transaction.
/// * [foreignAmount] - Foreign amount of the transaction.
/// * [currencyId] - Submit either a currency_id or a currency_code.
/// * [currencyCode] - Submit either a currency_id or a currency_code.
/// * [foreignCurrencyId] - Submit either a foreign_currency_id or a foreign_currency_code, or neither.
/// * [foreignCurrencyCode] - Submit either a foreign_currency_id or a foreign_currency_code, or neither.
/// * [budgetId] - The budget ID for this transaction.
/// * [categoryId] - Category ID for this transaction.
/// * [sourceId] - ID of the source account.
/// * [destinationId] - ID of the destination account.
/// * [tags] - Array of tags.
/// * [piggyBankId] - Optional.
/// * [billId] - Optional.
@BuiltValue()
abstract class RecurrenceTransactionStore implements Built<RecurrenceTransactionStore, RecurrenceTransactionStoreBuilder> {
  @BuiltValueField(wireName: r'description')
  String get description;

  /// Amount of the transaction.
  @BuiltValueField(wireName: r'amount')
  String get amount;

  /// Foreign amount of the transaction.
  @BuiltValueField(wireName: r'foreign_amount')
  String? get foreignAmount;

  /// Submit either a currency_id or a currency_code.
  @BuiltValueField(wireName: r'currency_id')
  String? get currencyId;

  /// Submit either a currency_id or a currency_code.
  @BuiltValueField(wireName: r'currency_code')
  String? get currencyCode;

  /// Submit either a foreign_currency_id or a foreign_currency_code, or neither.
  @BuiltValueField(wireName: r'foreign_currency_id')
  String? get foreignCurrencyId;

  /// Submit either a foreign_currency_id or a foreign_currency_code, or neither.
  @BuiltValueField(wireName: r'foreign_currency_code')
  String? get foreignCurrencyCode;

  /// The budget ID for this transaction.
  @BuiltValueField(wireName: r'budget_id')
  String? get budgetId;

  /// Category ID for this transaction.
  @BuiltValueField(wireName: r'category_id')
  String? get categoryId;

  /// ID of the source account.
  @BuiltValueField(wireName: r'source_id')
  String get sourceId;

  /// ID of the destination account.
  @BuiltValueField(wireName: r'destination_id')
  String get destinationId;

  /// Array of tags.
  @BuiltValueField(wireName: r'tags')
  BuiltList<String>? get tags;

  /// Optional.
  @BuiltValueField(wireName: r'piggy_bank_id')
  String? get piggyBankId;

  /// Optional.
  @BuiltValueField(wireName: r'bill_id')
  String? get billId;

  RecurrenceTransactionStore._();

  factory RecurrenceTransactionStore([void updates(RecurrenceTransactionStoreBuilder b)]) = _$RecurrenceTransactionStore;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(RecurrenceTransactionStoreBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<RecurrenceTransactionStore> get serializer => _$RecurrenceTransactionStoreSerializer();
}

class _$RecurrenceTransactionStoreSerializer implements PrimitiveSerializer<RecurrenceTransactionStore> {
  @override
  final Iterable<Type> types = const [RecurrenceTransactionStore, _$RecurrenceTransactionStore];

  @override
  final String wireName = r'RecurrenceTransactionStore';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    RecurrenceTransactionStore object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'description';
    yield serializers.serialize(
      object.description,
      specifiedType: const FullType(String),
    );
    yield r'amount';
    yield serializers.serialize(
      object.amount,
      specifiedType: const FullType(String),
    );
    if (object.foreignAmount != null) {
      yield r'foreign_amount';
      yield serializers.serialize(
        object.foreignAmount,
        specifiedType: const FullType.nullable(String),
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
        specifiedType: const FullType(String),
      );
    }
    if (object.categoryId != null) {
      yield r'category_id';
      yield serializers.serialize(
        object.categoryId,
        specifiedType: const FullType(String),
      );
    }
    yield r'source_id';
    yield serializers.serialize(
      object.sourceId,
      specifiedType: const FullType(String),
    );
    yield r'destination_id';
    yield serializers.serialize(
      object.destinationId,
      specifiedType: const FullType(String),
    );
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
    if (object.billId != null) {
      yield r'bill_id';
      yield serializers.serialize(
        object.billId,
        specifiedType: const FullType.nullable(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    RecurrenceTransactionStore object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required RecurrenceTransactionStoreBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'description':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.description = valueDes;
          break;
        case r'amount':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.amount = valueDes;
          break;
        case r'foreign_amount':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.foreignAmount = valueDes;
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
        case r'category_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.categoryId = valueDes;
          break;
        case r'source_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.sourceId = valueDes;
          break;
        case r'destination_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.destinationId = valueDes;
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
        case r'bill_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.billId = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  RecurrenceTransactionStore deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = RecurrenceTransactionStoreBuilder();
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

