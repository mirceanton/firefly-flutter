//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:firefly_api_client/src/model/currency_properties.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'currency_read.g.dart';

/// CurrencyRead
///
/// Properties:
/// * [type] - Immutable value
/// * [id] 
/// * [attributes] 
@BuiltValue()
abstract class CurrencyRead implements Built<CurrencyRead, CurrencyReadBuilder> {
  /// Immutable value
  @BuiltValueField(wireName: r'type')
  String get type;

  @BuiltValueField(wireName: r'id')
  String get id;

  @BuiltValueField(wireName: r'attributes')
  CurrencyProperties get attributes;

  CurrencyRead._();

  factory CurrencyRead([void updates(CurrencyReadBuilder b)]) = _$CurrencyRead;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(CurrencyReadBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<CurrencyRead> get serializer => _$CurrencyReadSerializer();
}

class _$CurrencyReadSerializer implements PrimitiveSerializer<CurrencyRead> {
  @override
  final Iterable<Type> types = const [CurrencyRead, _$CurrencyRead];

  @override
  final String wireName = r'CurrencyRead';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    CurrencyRead object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'type';
    yield serializers.serialize(
      object.type,
      specifiedType: const FullType(String),
    );
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(String),
    );
    yield r'attributes';
    yield serializers.serialize(
      object.attributes,
      specifiedType: const FullType(CurrencyProperties),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    CurrencyRead object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required CurrencyReadBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'type':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.type = valueDes;
          break;
        case r'id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.id = valueDes;
          break;
        case r'attributes':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(CurrencyProperties),
          ) as CurrencyProperties;
          result.attributes.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  CurrencyRead deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = CurrencyReadBuilder();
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

