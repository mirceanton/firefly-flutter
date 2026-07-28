//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:firefly_api_client/src/model/meta.dart';
import 'package:firefly_api_client/src/model/budget_read.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'budget_array.g.dart';

/// BudgetArray
///
/// Properties:
/// * [data] 
/// * [meta] 
@BuiltValue()
abstract class BudgetArray implements Built<BudgetArray, BudgetArrayBuilder> {
  @BuiltValueField(wireName: r'data')
  BuiltList<BudgetRead> get data;

  @BuiltValueField(wireName: r'meta')
  Meta get meta;

  BudgetArray._();

  factory BudgetArray([void updates(BudgetArrayBuilder b)]) = _$BudgetArray;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(BudgetArrayBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<BudgetArray> get serializer => _$BudgetArraySerializer();
}

class _$BudgetArraySerializer implements PrimitiveSerializer<BudgetArray> {
  @override
  final Iterable<Type> types = const [BudgetArray, _$BudgetArray];

  @override
  final String wireName = r'BudgetArray';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    BudgetArray object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'data';
    yield serializers.serialize(
      object.data,
      specifiedType: const FullType(BuiltList, [FullType(BudgetRead)]),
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
    BudgetArray object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required BudgetArrayBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'data':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(BudgetRead)]),
          ) as BuiltList<BudgetRead>;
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
  BudgetArray deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = BudgetArrayBuilder();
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

