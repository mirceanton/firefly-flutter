//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:firefly_api_client/src/model/date.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'currency_exchange_rate_store.g.dart';

/// CurrencyExchangeRateStore
///
/// Properties:
/// * [date] - The date to which the exchange rate is applicable.
/// * [from] - The base currency code.
/// * [to] - The destination currency code.
/// * [rate] - The exchange rate from the base currency to the destination currency.
@BuiltValue()
abstract class CurrencyExchangeRateStore implements Built<CurrencyExchangeRateStore, CurrencyExchangeRateStoreBuilder> {
  /// The date to which the exchange rate is applicable.
  @BuiltValueField(wireName: r'date')
  Date get date;

  /// The base currency code.
  @BuiltValueField(wireName: r'from')
  String get from;

  /// The destination currency code.
  @BuiltValueField(wireName: r'to')
  String get to;

  /// The exchange rate from the base currency to the destination currency.
  @BuiltValueField(wireName: r'rate')
  String? get rate;

  CurrencyExchangeRateStore._();

  factory CurrencyExchangeRateStore([void updates(CurrencyExchangeRateStoreBuilder b)]) = _$CurrencyExchangeRateStore;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(CurrencyExchangeRateStoreBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<CurrencyExchangeRateStore> get serializer => _$CurrencyExchangeRateStoreSerializer();
}

class _$CurrencyExchangeRateStoreSerializer implements PrimitiveSerializer<CurrencyExchangeRateStore> {
  @override
  final Iterable<Type> types = const [CurrencyExchangeRateStore, _$CurrencyExchangeRateStore];

  @override
  final String wireName = r'CurrencyExchangeRateStore';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    CurrencyExchangeRateStore object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'date';
    yield serializers.serialize(
      object.date,
      specifiedType: const FullType(Date),
    );
    yield r'from';
    yield serializers.serialize(
      object.from,
      specifiedType: const FullType(String),
    );
    yield r'to';
    yield serializers.serialize(
      object.to,
      specifiedType: const FullType(String),
    );
    if (object.rate != null) {
      yield r'rate';
      yield serializers.serialize(
        object.rate,
        specifiedType: const FullType(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    CurrencyExchangeRateStore object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required CurrencyExchangeRateStoreBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'date':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(Date),
          ) as Date;
          result.date = valueDes;
          break;
        case r'from':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.from = valueDes;
          break;
        case r'to':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.to = valueDes;
          break;
        case r'rate':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.rate = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  CurrencyExchangeRateStore deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = CurrencyExchangeRateStoreBuilder();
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

