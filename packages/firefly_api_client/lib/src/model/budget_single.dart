//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:firefly_api_client/src/model/budget_read.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'budget_single.g.dart';

/// BudgetSingle
///
/// Properties:
/// * [data] 
@BuiltValue()
abstract class BudgetSingle implements Built<BudgetSingle, BudgetSingleBuilder> {
  @BuiltValueField(wireName: r'data')
  BudgetRead get data;

  BudgetSingle._();

  factory BudgetSingle([void updates(BudgetSingleBuilder b)]) = _$BudgetSingle;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(BudgetSingleBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<BudgetSingle> get serializer => _$BudgetSingleSerializer();
}

class _$BudgetSingleSerializer implements PrimitiveSerializer<BudgetSingle> {
  @override
  final Iterable<Type> types = const [BudgetSingle, _$BudgetSingle];

  @override
  final String wireName = r'BudgetSingle';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    BudgetSingle object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'data';
    yield serializers.serialize(
      object.data,
      specifiedType: const FullType(BudgetRead),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    BudgetSingle object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required BudgetSingleBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'data':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BudgetRead),
          ) as BudgetRead;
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
  BudgetSingle deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = BudgetSingleBuilder();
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

