//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:firefly_api_client/src/model/rule_group_read.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'rule_group_single.g.dart';

/// RuleGroupSingle
///
/// Properties:
/// * [data] 
@BuiltValue()
abstract class RuleGroupSingle implements Built<RuleGroupSingle, RuleGroupSingleBuilder> {
  @BuiltValueField(wireName: r'data')
  RuleGroupRead get data;

  RuleGroupSingle._();

  factory RuleGroupSingle([void updates(RuleGroupSingleBuilder b)]) = _$RuleGroupSingle;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(RuleGroupSingleBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<RuleGroupSingle> get serializer => _$RuleGroupSingleSerializer();
}

class _$RuleGroupSingleSerializer implements PrimitiveSerializer<RuleGroupSingle> {
  @override
  final Iterable<Type> types = const [RuleGroupSingle, _$RuleGroupSingle];

  @override
  final String wireName = r'RuleGroupSingle';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    RuleGroupSingle object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'data';
    yield serializers.serialize(
      object.data,
      specifiedType: const FullType(RuleGroupRead),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    RuleGroupSingle object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required RuleGroupSingleBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'data':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(RuleGroupRead),
          ) as RuleGroupRead;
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
  RuleGroupSingle deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = RuleGroupSingleBuilder();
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

