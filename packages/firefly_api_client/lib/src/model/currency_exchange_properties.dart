//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'currency_exchange_properties.g.dart';

/// CurrencyExchangeProperties
///
/// Properties:
/// * [createdAt] 
/// * [updatedAt] 
/// * [fromCurrencyId] - Base currency ID for this exchange rate entry.
/// * [fromCurrencyName] - Base currency name for this exchange rate entry.
/// * [fromCurrencyCode] - Base currency code for this exchange rate entry.
/// * [fromCurrencySymbol] - Base currency symbol for this exchange rate entry.
/// * [fromCurrencyDecimalPlaces] - Base currency decimal places for this exchange rate entry.
/// * [toCurrencyId] - Destination currency ID for this exchange rate entry.
/// * [toCurrencyName] - Destination currency name for this exchange rate entry.
/// * [toCurrencyCode] - Destination currency code for this exchange rate entry.
/// * [toCurrencySymbol] - Destination currency symbol for this exchange rate entry.
/// * [toCurrencyDecimalPlaces] - Destination currency decimal places for this exchange rate entry.
/// * [rate] - The actual exchange rate. How many 'to' currency will you get for 1 'from' currency?
/// * [date] - Date and time of the exchange rate.
@BuiltValue()
abstract class CurrencyExchangeProperties implements Built<CurrencyExchangeProperties, CurrencyExchangePropertiesBuilder> {
  @BuiltValueField(wireName: r'created_at')
  DateTime? get createdAt;

  @BuiltValueField(wireName: r'updated_at')
  DateTime? get updatedAt;

  /// Base currency ID for this exchange rate entry.
  @BuiltValueField(wireName: r'from_currency_id')
  String? get fromCurrencyId;

  /// Base currency name for this exchange rate entry.
  @BuiltValueField(wireName: r'from_currency_name')
  String? get fromCurrencyName;

  /// Base currency code for this exchange rate entry.
  @BuiltValueField(wireName: r'from_currency_code')
  String? get fromCurrencyCode;

  /// Base currency symbol for this exchange rate entry.
  @BuiltValueField(wireName: r'from_currency_symbol')
  String? get fromCurrencySymbol;

  /// Base currency decimal places for this exchange rate entry.
  @BuiltValueField(wireName: r'from_currency_decimal_places')
  int? get fromCurrencyDecimalPlaces;

  /// Destination currency ID for this exchange rate entry.
  @BuiltValueField(wireName: r'to_currency_id')
  String? get toCurrencyId;

  /// Destination currency name for this exchange rate entry.
  @BuiltValueField(wireName: r'to_currency_name')
  String? get toCurrencyName;

  /// Destination currency code for this exchange rate entry.
  @BuiltValueField(wireName: r'to_currency_code')
  String? get toCurrencyCode;

  /// Destination currency symbol for this exchange rate entry.
  @BuiltValueField(wireName: r'to_currency_symbol')
  String? get toCurrencySymbol;

  /// Destination currency decimal places for this exchange rate entry.
  @BuiltValueField(wireName: r'to_currency_decimal_places')
  int? get toCurrencyDecimalPlaces;

  /// The actual exchange rate. How many 'to' currency will you get for 1 'from' currency?
  @BuiltValueField(wireName: r'rate')
  String? get rate;

  /// Date and time of the exchange rate.
  @BuiltValueField(wireName: r'date')
  DateTime? get date;

  CurrencyExchangeProperties._();

  factory CurrencyExchangeProperties([void updates(CurrencyExchangePropertiesBuilder b)]) = _$CurrencyExchangeProperties;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(CurrencyExchangePropertiesBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<CurrencyExchangeProperties> get serializer => _$CurrencyExchangePropertiesSerializer();
}

class _$CurrencyExchangePropertiesSerializer implements PrimitiveSerializer<CurrencyExchangeProperties> {
  @override
  final Iterable<Type> types = const [CurrencyExchangeProperties, _$CurrencyExchangeProperties];

  @override
  final String wireName = r'CurrencyExchangeProperties';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    CurrencyExchangeProperties object, {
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
    if (object.fromCurrencyId != null) {
      yield r'from_currency_id';
      yield serializers.serialize(
        object.fromCurrencyId,
        specifiedType: const FullType(String),
      );
    }
    if (object.fromCurrencyName != null) {
      yield r'from_currency_name';
      yield serializers.serialize(
        object.fromCurrencyName,
        specifiedType: const FullType(String),
      );
    }
    if (object.fromCurrencyCode != null) {
      yield r'from_currency_code';
      yield serializers.serialize(
        object.fromCurrencyCode,
        specifiedType: const FullType(String),
      );
    }
    if (object.fromCurrencySymbol != null) {
      yield r'from_currency_symbol';
      yield serializers.serialize(
        object.fromCurrencySymbol,
        specifiedType: const FullType(String),
      );
    }
    if (object.fromCurrencyDecimalPlaces != null) {
      yield r'from_currency_decimal_places';
      yield serializers.serialize(
        object.fromCurrencyDecimalPlaces,
        specifiedType: const FullType(int),
      );
    }
    if (object.toCurrencyId != null) {
      yield r'to_currency_id';
      yield serializers.serialize(
        object.toCurrencyId,
        specifiedType: const FullType(String),
      );
    }
    if (object.toCurrencyName != null) {
      yield r'to_currency_name';
      yield serializers.serialize(
        object.toCurrencyName,
        specifiedType: const FullType(String),
      );
    }
    if (object.toCurrencyCode != null) {
      yield r'to_currency_code';
      yield serializers.serialize(
        object.toCurrencyCode,
        specifiedType: const FullType(String),
      );
    }
    if (object.toCurrencySymbol != null) {
      yield r'to_currency_symbol';
      yield serializers.serialize(
        object.toCurrencySymbol,
        specifiedType: const FullType(String),
      );
    }
    if (object.toCurrencyDecimalPlaces != null) {
      yield r'to_currency_decimal_places';
      yield serializers.serialize(
        object.toCurrencyDecimalPlaces,
        specifiedType: const FullType(int),
      );
    }
    if (object.rate != null) {
      yield r'rate';
      yield serializers.serialize(
        object.rate,
        specifiedType: const FullType(String),
      );
    }
    if (object.date != null) {
      yield r'date';
      yield serializers.serialize(
        object.date,
        specifiedType: const FullType(DateTime),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    CurrencyExchangeProperties object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required CurrencyExchangePropertiesBuilder result,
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
        case r'from_currency_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.fromCurrencyId = valueDes;
          break;
        case r'from_currency_name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.fromCurrencyName = valueDes;
          break;
        case r'from_currency_code':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.fromCurrencyCode = valueDes;
          break;
        case r'from_currency_symbol':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.fromCurrencySymbol = valueDes;
          break;
        case r'from_currency_decimal_places':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.fromCurrencyDecimalPlaces = valueDes;
          break;
        case r'to_currency_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.toCurrencyId = valueDes;
          break;
        case r'to_currency_name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.toCurrencyName = valueDes;
          break;
        case r'to_currency_code':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.toCurrencyCode = valueDes;
          break;
        case r'to_currency_symbol':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.toCurrencySymbol = valueDes;
          break;
        case r'to_currency_decimal_places':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.toCurrencyDecimalPlaces = valueDes;
          break;
        case r'rate':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.rate = valueDes;
          break;
        case r'date':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DateTime),
          ) as DateTime?;
          if (valueDes == null) continue;
          result.date = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  CurrencyExchangeProperties deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = CurrencyExchangePropertiesBuilder();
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

