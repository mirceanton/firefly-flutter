//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:firefly_api_client/src/model/available_budget_properties.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'available_budget_read.g.dart';

/// AvailableBudgetRead
///
/// Properties:
/// * [type] - Immutable value
/// * [id] 
/// * [attributes] 
@BuiltValue()
abstract class AvailableBudgetRead implements Built<AvailableBudgetRead, AvailableBudgetReadBuilder> {
  /// Immutable value
  @BuiltValueField(wireName: r'type')
  String get type;

  @BuiltValueField(wireName: r'id')
  String get id;

  @BuiltValueField(wireName: r'attributes')
  AvailableBudgetProperties get attributes;

  AvailableBudgetRead._();

  factory AvailableBudgetRead([void updates(AvailableBudgetReadBuilder b)]) = _$AvailableBudgetRead;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(AvailableBudgetReadBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<AvailableBudgetRead> get serializer => _$AvailableBudgetReadSerializer();
}

class _$AvailableBudgetReadSerializer implements PrimitiveSerializer<AvailableBudgetRead> {
  @override
  final Iterable<Type> types = const [AvailableBudgetRead, _$AvailableBudgetRead];

  @override
  final String wireName = r'AvailableBudgetRead';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    AvailableBudgetRead object, {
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
      specifiedType: const FullType(AvailableBudgetProperties),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    AvailableBudgetRead object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required AvailableBudgetReadBuilder result,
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
            specifiedType: const FullType(AvailableBudgetProperties),
          ) as AvailableBudgetProperties;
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
  AvailableBudgetRead deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = AvailableBudgetReadBuilder();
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

