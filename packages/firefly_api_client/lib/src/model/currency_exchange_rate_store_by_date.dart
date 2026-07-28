//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'currency_exchange_rate_store_by_date.g.dart';

/// CurrencyExchangeRateStoreByDate
///
/// Properties:
/// * [from] - The 'from'-currency
/// * [rates] - The actual entries for this data set. They 'key' value is 'to' currency. The value is the exchange rate.
@BuiltValue()
abstract class CurrencyExchangeRateStoreByDate implements Built<CurrencyExchangeRateStoreByDate, CurrencyExchangeRateStoreByDateBuilder> {
  /// The 'from'-currency
  @BuiltValueField(wireName: r'from')
  String get from;

  /// The actual entries for this data set. They 'key' value is 'to' currency. The value is the exchange rate.
  @BuiltValueField(wireName: r'rates')
  BuiltMap<String, String> get rates;

  CurrencyExchangeRateStoreByDate._();

  factory CurrencyExchangeRateStoreByDate([void updates(CurrencyExchangeRateStoreByDateBuilder b)]) = _$CurrencyExchangeRateStoreByDate;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(CurrencyExchangeRateStoreByDateBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<CurrencyExchangeRateStoreByDate> get serializer => _$CurrencyExchangeRateStoreByDateSerializer();
}

class _$CurrencyExchangeRateStoreByDateSerializer implements PrimitiveSerializer<CurrencyExchangeRateStoreByDate> {
  @override
  final Iterable<Type> types = const [CurrencyExchangeRateStoreByDate, _$CurrencyExchangeRateStoreByDate];

  @override
  final String wireName = r'CurrencyExchangeRateStoreByDate';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    CurrencyExchangeRateStoreByDate object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'from';
    yield serializers.serialize(
      object.from,
      specifiedType: const FullType(String),
    );
    yield r'rates';
    yield serializers.serialize(
      object.rates,
      specifiedType: const FullType(BuiltMap, [FullType(String), FullType(String)]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    CurrencyExchangeRateStoreByDate object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required CurrencyExchangeRateStoreByDateBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'from':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.from = valueDes;
          break;
        case r'rates':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltMap, [FullType(String), FullType(String)]),
          ) as BuiltMap<String, String>;
          result.rates.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  CurrencyExchangeRateStoreByDate deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = CurrencyExchangeRateStoreByDateBuilder();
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

