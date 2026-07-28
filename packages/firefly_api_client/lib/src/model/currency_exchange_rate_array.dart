//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:firefly_api_client/src/model/meta.dart';
import 'package:firefly_api_client/src/model/currency_exchange_rate_read.dart';
import 'package:firefly_api_client/src/model/page_link.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'currency_exchange_rate_array.g.dart';

/// CurrencyExchangeRateArray
///
/// Properties:
/// * [data] 
/// * [meta] 
/// * [links] 
@BuiltValue()
abstract class CurrencyExchangeRateArray implements Built<CurrencyExchangeRateArray, CurrencyExchangeRateArrayBuilder> {
  @BuiltValueField(wireName: r'data')
  BuiltList<CurrencyExchangeRateRead> get data;

  @BuiltValueField(wireName: r'meta')
  Meta get meta;

  @BuiltValueField(wireName: r'links')
  PageLink get links;

  CurrencyExchangeRateArray._();

  factory CurrencyExchangeRateArray([void updates(CurrencyExchangeRateArrayBuilder b)]) = _$CurrencyExchangeRateArray;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(CurrencyExchangeRateArrayBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<CurrencyExchangeRateArray> get serializer => _$CurrencyExchangeRateArraySerializer();
}

class _$CurrencyExchangeRateArraySerializer implements PrimitiveSerializer<CurrencyExchangeRateArray> {
  @override
  final Iterable<Type> types = const [CurrencyExchangeRateArray, _$CurrencyExchangeRateArray];

  @override
  final String wireName = r'CurrencyExchangeRateArray';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    CurrencyExchangeRateArray object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'data';
    yield serializers.serialize(
      object.data,
      specifiedType: const FullType(BuiltList, [FullType(CurrencyExchangeRateRead)]),
    );
    yield r'meta';
    yield serializers.serialize(
      object.meta,
      specifiedType: const FullType(Meta),
    );
    yield r'links';
    yield serializers.serialize(
      object.links,
      specifiedType: const FullType(PageLink),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    CurrencyExchangeRateArray object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required CurrencyExchangeRateArrayBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'data':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(CurrencyExchangeRateRead)]),
          ) as BuiltList<CurrencyExchangeRateRead>;
          result.data.replace(valueDes);
          break;
        case r'meta':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(Meta),
          ) as Meta;
          result.meta.replace(valueDes);
          break;
        case r'links':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(PageLink),
          ) as PageLink;
          result.links.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  CurrencyExchangeRateArray deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = CurrencyExchangeRateArrayBuilder();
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

