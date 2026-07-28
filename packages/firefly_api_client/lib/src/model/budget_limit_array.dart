//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:firefly_api_client/src/model/meta.dart';
import 'package:firefly_api_client/src/model/budget_limit_read.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'budget_limit_array.g.dart';

/// BudgetLimitArray
///
/// Properties:
/// * [data] 
/// * [meta] 
@BuiltValue()
abstract class BudgetLimitArray implements Built<BudgetLimitArray, BudgetLimitArrayBuilder> {
  @BuiltValueField(wireName: r'data')
  BuiltList<BudgetLimitRead> get data;

  @BuiltValueField(wireName: r'meta')
  Meta get meta;

  BudgetLimitArray._();

  factory BudgetLimitArray([void updates(BudgetLimitArrayBuilder b)]) = _$BudgetLimitArray;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(BudgetLimitArrayBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<BudgetLimitArray> get serializer => _$BudgetLimitArraySerializer();
}

class _$BudgetLimitArraySerializer implements PrimitiveSerializer<BudgetLimitArray> {
  @override
  final Iterable<Type> types = const [BudgetLimitArray, _$BudgetLimitArray];

  @override
  final String wireName = r'BudgetLimitArray';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    BudgetLimitArray object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'data';
    yield serializers.serialize(
      object.data,
      specifiedType: const FullType(BuiltList, [FullType(BudgetLimitRead)]),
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
    BudgetLimitArray object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required BudgetLimitArrayBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'data':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(BudgetLimitRead)]),
          ) as BuiltList<BudgetLimitRead>;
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
  BudgetLimitArray deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = BudgetLimitArrayBuilder();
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

