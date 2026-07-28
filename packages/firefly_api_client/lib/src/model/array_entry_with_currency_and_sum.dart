//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'array_entry_with_currency_and_sum.g.dart';

/// ArrayEntryWithCurrencyAndSum
///
/// Properties:
/// * [currencyId] 
/// * [currencyCode] 
/// * [currencySymbol] 
/// * [currencyDecimalPlaces] - Number of decimals supported by the currency
/// * [sum] - The amount earned, spent or transferred.
@BuiltValue()
abstract class ArrayEntryWithCurrencyAndSum implements Built<ArrayEntryWithCurrencyAndSum, ArrayEntryWithCurrencyAndSumBuilder> {
  @BuiltValueField(wireName: r'currency_id')
  String? get currencyId;

  @BuiltValueField(wireName: r'currency_code')
  String? get currencyCode;

  @BuiltValueField(wireName: r'currency_symbol')
  String? get currencySymbol;

  /// Number of decimals supported by the currency
  @BuiltValueField(wireName: r'currency_decimal_places')
  int? get currencyDecimalPlaces;

  /// The amount earned, spent or transferred.
  @BuiltValueField(wireName: r'sum')
  String? get sum;

  ArrayEntryWithCurrencyAndSum._();

  factory ArrayEntryWithCurrencyAndSum([void updates(ArrayEntryWithCurrencyAndSumBuilder b)]) = _$ArrayEntryWithCurrencyAndSum;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ArrayEntryWithCurrencyAndSumBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ArrayEntryWithCurrencyAndSum> get serializer => _$ArrayEntryWithCurrencyAndSumSerializer();
}

class _$ArrayEntryWithCurrencyAndSumSerializer implements PrimitiveSerializer<ArrayEntryWithCurrencyAndSum> {
  @override
  final Iterable<Type> types = const [ArrayEntryWithCurrencyAndSum, _$ArrayEntryWithCurrencyAndSum];

  @override
  final String wireName = r'ArrayEntryWithCurrencyAndSum';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ArrayEntryWithCurrencyAndSum object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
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
    if (object.sum != null) {
      yield r'sum';
      yield serializers.serialize(
        object.sum,
        specifiedType: const FullType(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    ArrayEntryWithCurrencyAndSum object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ArrayEntryWithCurrencyAndSumBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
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
        case r'sum':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.sum = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ArrayEntryWithCurrencyAndSum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ArrayEntryWithCurrencyAndSumBuilder();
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

