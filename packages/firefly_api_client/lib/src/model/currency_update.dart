//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'currency_update.g.dart';

/// CurrencyUpdate
///
/// Properties:
/// * [enabled] - If the currency is enabled
/// * [primary] - If the currency must be the primary for the user. You can only submit TRUE. Submitting FALSE will not drop this currency as the primary currency, because then the system would be without one.
/// * [code] - The currency code
/// * [name] - The currency name
/// * [symbol] - The currency symbol
/// * [decimalPlaces] - How many decimals to use when displaying this currency. Between 0 and 16.
@BuiltValue()
abstract class CurrencyUpdate implements Built<CurrencyUpdate, CurrencyUpdateBuilder> {
  /// If the currency is enabled
  @BuiltValueField(wireName: r'enabled')
  bool? get enabled;

  /// If the currency must be the primary for the user. You can only submit TRUE. Submitting FALSE will not drop this currency as the primary currency, because then the system would be without one.
  @BuiltValueField(wireName: r'primary')
  bool? get primary;

  /// The currency code
  @BuiltValueField(wireName: r'code')
  String? get code;

  /// The currency name
  @BuiltValueField(wireName: r'name')
  String? get name;

  /// The currency symbol
  @BuiltValueField(wireName: r'symbol')
  String? get symbol;

  /// How many decimals to use when displaying this currency. Between 0 and 16.
  @BuiltValueField(wireName: r'decimal_places')
  int? get decimalPlaces;

  CurrencyUpdate._();

  factory CurrencyUpdate([void updates(CurrencyUpdateBuilder b)]) = _$CurrencyUpdate;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(CurrencyUpdateBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<CurrencyUpdate> get serializer => _$CurrencyUpdateSerializer();
}

class _$CurrencyUpdateSerializer implements PrimitiveSerializer<CurrencyUpdate> {
  @override
  final Iterable<Type> types = const [CurrencyUpdate, _$CurrencyUpdate];

  @override
  final String wireName = r'CurrencyUpdate';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    CurrencyUpdate object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.enabled != null) {
      yield r'enabled';
      yield serializers.serialize(
        object.enabled,
        specifiedType: const FullType(bool),
      );
    }
    if (object.primary != null) {
      yield r'primary';
      yield serializers.serialize(
        object.primary,
        specifiedType: const FullType(bool),
      );
    }
    if (object.code != null) {
      yield r'code';
      yield serializers.serialize(
        object.code,
        specifiedType: const FullType(String),
      );
    }
    if (object.name != null) {
      yield r'name';
      yield serializers.serialize(
        object.name,
        specifiedType: const FullType(String),
      );
    }
    if (object.symbol != null) {
      yield r'symbol';
      yield serializers.serialize(
        object.symbol,
        specifiedType: const FullType(String),
      );
    }
    if (object.decimalPlaces != null) {
      yield r'decimal_places';
      yield serializers.serialize(
        object.decimalPlaces,
        specifiedType: const FullType(int),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    CurrencyUpdate object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required CurrencyUpdateBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'enabled':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.enabled = valueDes;
          break;
        case r'primary':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.primary = valueDes;
          break;
        case r'code':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.code = valueDes;
          break;
        case r'name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.name = valueDes;
          break;
        case r'symbol':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.symbol = valueDes;
          break;
        case r'decimal_places':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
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
  CurrencyUpdate deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = CurrencyUpdateBuilder();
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

