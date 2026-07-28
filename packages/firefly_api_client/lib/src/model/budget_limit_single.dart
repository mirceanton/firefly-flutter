//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:firefly_api_client/src/model/budget_limit_read.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'budget_limit_single.g.dart';

/// BudgetLimitSingle
///
/// Properties:
/// * [data] 
@BuiltValue()
abstract class BudgetLimitSingle implements Built<BudgetLimitSingle, BudgetLimitSingleBuilder> {
  @BuiltValueField(wireName: r'data')
  BudgetLimitRead get data;

  BudgetLimitSingle._();

  factory BudgetLimitSingle([void updates(BudgetLimitSingleBuilder b)]) = _$BudgetLimitSingle;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(BudgetLimitSingleBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<BudgetLimitSingle> get serializer => _$BudgetLimitSingleSerializer();
}

class _$BudgetLimitSingleSerializer implements PrimitiveSerializer<BudgetLimitSingle> {
  @override
  final Iterable<Type> types = const [BudgetLimitSingle, _$BudgetLimitSingle];

  @override
  final String wireName = r'BudgetLimitSingle';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    BudgetLimitSingle object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'data';
    yield serializers.serialize(
      object.data,
      specifiedType: const FullType(BudgetLimitRead),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    BudgetLimitSingle object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required BudgetLimitSingleBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'data':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BudgetLimitRead),
          ) as BudgetLimitRead;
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
  BudgetLimitSingle deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = BudgetLimitSingleBuilder();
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

