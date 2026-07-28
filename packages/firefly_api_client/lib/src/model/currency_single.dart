//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:firefly_api_client/src/model/currency_read.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'currency_single.g.dart';

/// CurrencySingle
///
/// Properties:
/// * [data] 
@BuiltValue()
abstract class CurrencySingle implements Built<CurrencySingle, CurrencySingleBuilder> {
  @BuiltValueField(wireName: r'data')
  CurrencyRead get data;

  CurrencySingle._();

  factory CurrencySingle([void updates(CurrencySingleBuilder b)]) = _$CurrencySingle;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(CurrencySingleBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<CurrencySingle> get serializer => _$CurrencySingleSerializer();
}

class _$CurrencySingleSerializer implements PrimitiveSerializer<CurrencySingle> {
  @override
  final Iterable<Type> types = const [CurrencySingle, _$CurrencySingle];

  @override
  final String wireName = r'CurrencySingle';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    CurrencySingle object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'data';
    yield serializers.serialize(
      object.data,
      specifiedType: const FullType(CurrencyRead),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    CurrencySingle object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required CurrencySingleBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'data':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(CurrencyRead),
          ) as CurrencyRead;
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
  CurrencySingle deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = CurrencySingleBuilder();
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

