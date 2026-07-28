//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'autocomplete_currency_code.g.dart';

/// AutocompleteCurrencyCode
///
/// Properties:
/// * [id] 
/// * [name] - Currency name with the code between brackets.
/// * [code] - Currency code.
/// * [symbol] 
/// * [decimalPlaces] 
@BuiltValue()
abstract class AutocompleteCurrencyCode implements Built<AutocompleteCurrencyCode, AutocompleteCurrencyCodeBuilder> {
  @BuiltValueField(wireName: r'id')
  String get id;

  /// Currency name with the code between brackets.
  @BuiltValueField(wireName: r'name')
  String get name;

  /// Currency code.
  @BuiltValueField(wireName: r'code')
  String get code;

  @BuiltValueField(wireName: r'symbol')
  String get symbol;

  @BuiltValueField(wireName: r'decimal_places')
  int get decimalPlaces;

  AutocompleteCurrencyCode._();

  factory AutocompleteCurrencyCode([void updates(AutocompleteCurrencyCodeBuilder b)]) = _$AutocompleteCurrencyCode;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(AutocompleteCurrencyCodeBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<AutocompleteCurrencyCode> get serializer => _$AutocompleteCurrencyCodeSerializer();
}

class _$AutocompleteCurrencyCodeSerializer implements PrimitiveSerializer<AutocompleteCurrencyCode> {
  @override
  final Iterable<Type> types = const [AutocompleteCurrencyCode, _$AutocompleteCurrencyCode];

  @override
  final String wireName = r'AutocompleteCurrencyCode';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    AutocompleteCurrencyCode object, {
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
    AutocompleteCurrencyCode object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required AutocompleteCurrencyCodeBuilder result,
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
  AutocompleteCurrencyCode deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = AutocompleteCurrencyCodeBuilder();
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

