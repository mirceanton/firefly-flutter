//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:firefly_api_client/src/model/rule_read.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'rule_single.g.dart';

/// RuleSingle
///
/// Properties:
/// * [data] 
@BuiltValue()
abstract class RuleSingle implements Built<RuleSingle, RuleSingleBuilder> {
  @BuiltValueField(wireName: r'data')
  RuleRead get data;

  RuleSingle._();

  factory RuleSingle([void updates(RuleSingleBuilder b)]) = _$RuleSingle;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(RuleSingleBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<RuleSingle> get serializer => _$RuleSingleSerializer();
}

class _$RuleSingleSerializer implements PrimitiveSerializer<RuleSingle> {
  @override
  final Iterable<Type> types = const [RuleSingle, _$RuleSingle];

  @override
  final String wireName = r'RuleSingle';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    RuleSingle object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'data';
    yield serializers.serialize(
      object.data,
      specifiedType: const FullType(RuleRead),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    RuleSingle object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required RuleSingleBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'data':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(RuleRead),
          ) as RuleRead;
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
  RuleSingle deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = RuleSingleBuilder();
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

