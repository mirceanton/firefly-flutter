//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:firefly_api_client/src/model/currency_exchange_rate_read.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'currency_exchange_rate_single.g.dart';

/// CurrencyExchangeRateSingle
///
/// Properties:
/// * [data] 
@BuiltValue()
abstract class CurrencyExchangeRateSingle implements Built<CurrencyExchangeRateSingle, CurrencyExchangeRateSingleBuilder> {
  @BuiltValueField(wireName: r'data')
  CurrencyExchangeRateRead get data;

  CurrencyExchangeRateSingle._();

  factory CurrencyExchangeRateSingle([void updates(CurrencyExchangeRateSingleBuilder b)]) = _$CurrencyExchangeRateSingle;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(CurrencyExchangeRateSingleBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<CurrencyExchangeRateSingle> get serializer => _$CurrencyExchangeRateSingleSerializer();
}

class _$CurrencyExchangeRateSingleSerializer implements PrimitiveSerializer<CurrencyExchangeRateSingle> {
  @override
  final Iterable<Type> types = const [CurrencyExchangeRateSingle, _$CurrencyExchangeRateSingle];

  @override
  final String wireName = r'CurrencyExchangeRateSingle';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    CurrencyExchangeRateSingle object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'data';
    yield serializers.serialize(
      object.data,
      specifiedType: const FullType(CurrencyExchangeRateRead),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    CurrencyExchangeRateSingle object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required CurrencyExchangeRateSingleBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'data':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(CurrencyExchangeRateRead),
          ) as CurrencyExchangeRateRead;
          result.data.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  CurrencyExchangeRateSingle deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = CurrencyExchangeRateSingleBuilder();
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

