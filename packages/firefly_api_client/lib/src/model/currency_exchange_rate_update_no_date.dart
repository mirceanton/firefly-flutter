//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'currency_exchange_rate_update_no_date.g.dart';

/// CurrencyExchangeRateUpdateNoDate
///
/// Properties:
/// * [rate] - The exchange rate from the base currency to the destination currency.
@BuiltValue()
abstract class CurrencyExchangeRateUpdateNoDate implements Built<CurrencyExchangeRateUpdateNoDate, CurrencyExchangeRateUpdateNoDateBuilder> {
  /// The exchange rate from the base currency to the destination currency.
  @BuiltValueField(wireName: r'rate')
  String get rate;

  CurrencyExchangeRateUpdateNoDate._();

  factory CurrencyExchangeRateUpdateNoDate([void updates(CurrencyExchangeRateUpdateNoDateBuilder b)]) = _$CurrencyExchangeRateUpdateNoDate;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(CurrencyExchangeRateUpdateNoDateBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<CurrencyExchangeRateUpdateNoDate> get serializer => _$CurrencyExchangeRateUpdateNoDateSerializer();
}

class _$CurrencyExchangeRateUpdateNoDateSerializer implements PrimitiveSerializer<CurrencyExchangeRateUpdateNoDate> {
  @override
  final Iterable<Type> types = const [CurrencyExchangeRateUpdateNoDate, _$CurrencyExchangeRateUpdateNoDate];

  @override
  final String wireName = r'CurrencyExchangeRateUpdateNoDate';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    CurrencyExchangeRateUpdateNoDate object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'rate';
    yield serializers.serialize(
      object.rate,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    CurrencyExchangeRateUpdateNoDate object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required CurrencyExchangeRateUpdateNoDateBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'rate':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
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
  CurrencyExchangeRateUpdateNoDate deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = CurrencyExchangeRateUpdateNoDateBuilder();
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

