//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:firefly_api_client/src/model/date.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'currency_exchange_rate_update.g.dart';

/// CurrencyExchangeRateUpdate
///
/// Properties:
/// * [date] - The date to which the exchange rate is applicable.
/// * [rate] - The exchange rate from the base currency to the destination currency.
/// * [from] - The base currency code.
/// * [to] - The destination currency code.
@BuiltValue()
abstract class CurrencyExchangeRateUpdate implements Built<CurrencyExchangeRateUpdate, CurrencyExchangeRateUpdateBuilder> {
  /// The date to which the exchange rate is applicable.
  @BuiltValueField(wireName: r'date')
  Date get date;

  /// The exchange rate from the base currency to the destination currency.
  @BuiltValueField(wireName: r'rate')
  String get rate;

  /// The base currency code.
  @BuiltValueField(wireName: r'from')
  String? get from;

  /// The destination currency code.
  @BuiltValueField(wireName: r'to')
  String? get to;

  CurrencyExchangeRateUpdate._();

  factory CurrencyExchangeRateUpdate([void updates(CurrencyExchangeRateUpdateBuilder b)]) = _$CurrencyExchangeRateUpdate;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(CurrencyExchangeRateUpdateBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<CurrencyExchangeRateUpdate> get serializer => _$CurrencyExchangeRateUpdateSerializer();
}

class _$CurrencyExchangeRateUpdateSerializer implements PrimitiveSerializer<CurrencyExchangeRateUpdate> {
  @override
  final Iterable<Type> types = const [CurrencyExchangeRateUpdate, _$CurrencyExchangeRateUpdate];

  @override
  final String wireName = r'CurrencyExchangeRateUpdate';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    CurrencyExchangeRateUpdate object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'date';
    yield serializers.serialize(
      object.date,
      specifiedType: const FullType(Date),
    );
    yield r'rate';
    yield serializers.serialize(
      object.rate,
      specifiedType: const FullType(String),
    );
    if (object.from != null) {
      yield r'from';
      yield serializers.serialize(
        object.from,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.to != null) {
      yield r'to';
      yield serializers.serialize(
        object.to,
        specifiedType: const FullType.nullable(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    CurrencyExchangeRateUpdate object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required CurrencyExchangeRateUpdateBuilder result,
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
        case r'rate':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.rate = valueDes;
          break;
        case r'from':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.from = valueDes;
          break;
        case r'to':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.to = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  CurrencyExchangeRateUpdate deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = CurrencyExchangeRateUpdateBuilder();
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

