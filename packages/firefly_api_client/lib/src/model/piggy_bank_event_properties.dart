//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'piggy_bank_event_properties.g.dart';

/// PiggyBankEventProperties
///
/// Properties:
/// * [createdAt] 
/// * [updatedAt] 
/// * [amount] 
/// * [pcAmount] 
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
/// * [transactionJournalId] - The journal associated with the event.
/// * [transactionGroupId] - The transaction group associated with the event.
@BuiltValue()
abstract class PiggyBankEventProperties implements Built<PiggyBankEventProperties, PiggyBankEventPropertiesBuilder> {
  @BuiltValueField(wireName: r'created_at')
  DateTime? get createdAt;

  @BuiltValueField(wireName: r'updated_at')
  DateTime? get updatedAt;

  @BuiltValueField(wireName: r'amount')
  String? get amount;

  @BuiltValueField(wireName: r'pc_amount')
  String? get pcAmount;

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

  /// The journal associated with the event.
  @BuiltValueField(wireName: r'transaction_journal_id')
  String? get transactionJournalId;

  /// The transaction group associated with the event.
  @BuiltValueField(wireName: r'transaction_group_id')
  String? get transactionGroupId;

  PiggyBankEventProperties._();

  factory PiggyBankEventProperties([void updates(PiggyBankEventPropertiesBuilder b)]) = _$PiggyBankEventProperties;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(PiggyBankEventPropertiesBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<PiggyBankEventProperties> get serializer => _$PiggyBankEventPropertiesSerializer();
}

class _$PiggyBankEventPropertiesSerializer implements PrimitiveSerializer<PiggyBankEventProperties> {
  @override
  final Iterable<Type> types = const [PiggyBankEventProperties, _$PiggyBankEventProperties];

  @override
  final String wireName = r'PiggyBankEventProperties';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    PiggyBankEventProperties object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.createdAt != null) {
      yield r'created_at';
      yield serializers.serialize(
        object.createdAt,
        specifiedType: const FullType(DateTime),
      );
    }
    if (object.updatedAt != null) {
      yield r'updated_at';
      yield serializers.serialize(
        object.updatedAt,
        specifiedType: const FullType(DateTime),
      );
    }
    if (object.amount != null) {
      yield r'amount';
      yield serializers.serialize(
        object.amount,
        specifiedType: const FullType(String),
      );
    }
    if (object.pcAmount != null) {
      yield r'pc_amount';
      yield serializers.serialize(
        object.pcAmount,
        specifiedType: const FullType(String),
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
    if (object.transactionJournalId != null) {
      yield r'transaction_journal_id';
      yield serializers.serialize(
        object.transactionJournalId,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.transactionGroupId != null) {
      yield r'transaction_group_id';
      yield serializers.serialize(
        object.transactionGroupId,
        specifiedType: const FullType.nullable(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    PiggyBankEventProperties object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required PiggyBankEventPropertiesBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'created_at':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DateTime),
          ) as DateTime?;
          if (valueDes == null) continue;
          result.createdAt = valueDes;
          break;
        case r'updated_at':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DateTime),
          ) as DateTime?;
          if (valueDes == null) continue;
          result.updatedAt = valueDes;
          break;
        case r'amount':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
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
        case r'transaction_journal_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.transactionJournalId = valueDes;
          break;
        case r'transaction_group_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.transactionGroupId = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  PiggyBankEventProperties deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = PiggyBankEventPropertiesBuilder();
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

