//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'autocomplete_currency.g.dart';

/// AutocompleteCurrency
///
/// Properties:
/// * [id] 
/// * [name] - Currency name.
/// * [code] - Currency code.
/// * [symbol] 
/// * [decimalPlaces] 
@BuiltValue()
abstract class AutocompleteCurrency implements Built<AutocompleteCurrency, AutocompleteCurrencyBuilder> {
  @BuiltValueField(wireName: r'id')
  String get id;

  /// Currency name.
  @BuiltValueField(wireName: r'name')
  String get name;

  /// Currency code.
  @BuiltValueField(wireName: r'code')
  String get code;

  @BuiltValueField(wireName: r'symbol')
  String get symbol;

  @BuiltValueField(wireName: r'decimal_places')
  int get decimalPlaces;

  AutocompleteCurrency._();

  factory AutocompleteCurrency([void updates(AutocompleteCurrencyBuilder b)]) = _$AutocompleteCurrency;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(AutocompleteCurrencyBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<AutocompleteCurrency> get serializer => _$AutocompleteCurrencySerializer();
}

class _$AutocompleteCurrencySerializer implements PrimitiveSerializer<AutocompleteCurrency> {
  @override
  final Iterable<Type> types = const [AutocompleteCurrency, _$AutocompleteCurrency];

  @override
  final String wireName = r'AutocompleteCurrency';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    AutocompleteCurrency object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(String),
    );
    yield r'name';
    yield serializers.serialize(
      object.name,
      specifiedType: const FullType(String),
    );
    yield r'code';
    yield serializers.serialize(
      object.code,
      specifiedType: const FullType(String),
    );
    yield r'symbol';
    yield serializers.serialize(
      object.symbol,
      specifiedType: const FullType(String),
    );
    yield r'decimal_places';
    yield serializers.serialize(
      object.decimalPlaces,
      specifiedType: const FullType(int),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    AutocompleteCurrency object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required AutocompleteCurrencyBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.id = valueDes;
          break;
        case r'name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.name = valueDes;
          break;
        case r'code':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.code = valueDes;
          break;
        case r'symbol':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.symbol = valueDes;
          break;
        case r'decimal_places':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.decimalPlaces = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  AutocompleteCurrency deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = AutocompleteCurrencyBuilder();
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

