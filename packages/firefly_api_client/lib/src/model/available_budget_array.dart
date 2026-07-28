//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:firefly_api_client/src/model/meta.dart';
import 'package:firefly_api_client/src/model/available_budget_read.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'available_budget_array.g.dart';

/// AvailableBudgetArray
///
/// Properties:
/// * [data] 
/// * [meta] 
@BuiltValue()
abstract class AvailableBudgetArray implements Built<AvailableBudgetArray, AvailableBudgetArrayBuilder> {
  @BuiltValueField(wireName: r'data')
  BuiltList<AvailableBudgetRead> get data;

  @BuiltValueField(wireName: r'meta')
  Meta get meta;

  AvailableBudgetArray._();

  factory AvailableBudgetArray([void updates(AvailableBudgetArrayBuilder b)]) = _$AvailableBudgetArray;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(AvailableBudgetArrayBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<AvailableBudgetArray> get serializer => _$AvailableBudgetArraySerializer();
}

class _$AvailableBudgetArraySerializer implements PrimitiveSerializer<AvailableBudgetArray> {
  @override
  final Iterable<Type> types = const [AvailableBudgetArray, _$AvailableBudgetArray];

  @override
  final String wireName = r'AvailableBudgetArray';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    AvailableBudgetArray object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'data';
    yield serializers.serialize(
      object.data,
      specifiedType: const FullType(BuiltList, [FullType(AvailableBudgetRead)]),
    );
    yield r'meta';
    yield serializers.serialize(
      object.meta,
      specifiedType: const FullType(Meta),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    AvailableBudgetArray object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required AvailableBudgetArrayBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'data':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(AvailableBudgetRead)]),
          ) as BuiltList<AvailableBudgetRead>;
          result.data.replace(valueDes);
          break;
        case r'meta':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(Meta),
          ) as Meta;
          result.meta.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  AvailableBudgetArray deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = AvailableBudgetArrayBuilder();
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

