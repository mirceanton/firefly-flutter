//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:firefly_api_client/src/model/rule_trigger_update.dart';
import 'package:built_collection/built_collection.dart';
import 'package:firefly_api_client/src/model/rule_trigger_type.dart';
import 'package:firefly_api_client/src/model/rule_action_update.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'rule_update.g.dart';

/// RuleUpdate
///
/// Properties:
/// * [title] 
/// * [description] 
/// * [ruleGroupId] - ID of the rule group under which the rule must be stored. Either this field or rule_group_title is mandatory.
/// * [order] 
/// * [trigger] 
/// * [active] - Whether or not the rule is even active. Default is true.
/// * [strict] - If the rule is set to be strict, ALL triggers must hit in order for the rule to fire. Otherwise, just one is enough. Default value is true.
/// * [stopProcessing] - If this value is true and the rule is triggered, other rules  after this one in the group will be skipped. Default value is false.
/// * [triggers] 
/// * [actions] 
@BuiltValue()
abstract class RuleUpdate implements Built<RuleUpdate, RuleUpdateBuilder> {
  @BuiltValueField(wireName: r'title')
  String? get title;

  @BuiltValueField(wireName: r'description')
  String? get description;

  /// ID of the rule group under which the rule must be stored. Either this field or rule_group_title is mandatory.
  @BuiltValueField(wireName: r'rule_group_id')
  String? get ruleGroupId;

  @BuiltValueField(wireName: r'order')
  int? get order;

  @BuiltValueField(wireName: r'trigger')
  RuleTriggerType? get trigger;
  // enum triggerEnum {  store-journal,  update-journal,  manual-activation,  };

  /// Whether or not the rule is even active. Default is true.
  @BuiltValueField(wireName: r'active')
  bool? get active;

  /// If the rule is set to be strict, ALL triggers must hit in order for the rule to fire. Otherwise, just one is enough. Default value is true.
  @BuiltValueField(wireName: r'strict')
  bool? get strict;

  /// If this value is true and the rule is triggered, other rules  after this one in the group will be skipped. Default value is false.
  @BuiltValueField(wireName: r'stop_processing')
  bool? get stopProcessing;

  @BuiltValueField(wireName: r'triggers')
  BuiltList<RuleTriggerUpdate>? get triggers;

  @BuiltValueField(wireName: r'actions')
  BuiltList<RuleActionUpdate>? get actions;

  RuleUpdate._();

  factory RuleUpdate([void updates(RuleUpdateBuilder b)]) = _$RuleUpdate;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(RuleUpdateBuilder b) => b
      ..active = true
      ..stopProcessing = false;

  @BuiltValueSerializer(custom: true)
  static Serializer<RuleUpdate> get serializer => _$RuleUpdateSerializer();
}

class _$RuleUpdateSerializer implements PrimitiveSerializer<RuleUpdate> {
  @override
  final Iterable<Type> types = const [RuleUpdate, _$RuleUpdate];

  @override
  final String wireName = r'RuleUpdate';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    RuleUpdate object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.title != null) {
      yield r'title';
      yield serializers.serialize(
        object.title,
        specifiedType: const FullType(String),
      );
    }
    if (object.description != null) {
      yield r'description';
      yield serializers.serialize(
        object.description,
        specifiedType: const FullType(String),
      );
    }
    if (object.ruleGroupId != null) {
      yield r'rule_group_id';
      yield serializers.serialize(
        object.ruleGroupId,
        specifiedType: const FullType(String),
      );
    }
    if (object.order != null) {
      yield r'order';
      yield serializers.serialize(
        object.order,
        specifiedType: const FullType(int),
      );
    }
    if (object.trigger != null) {
      yield r'trigger';
      yield serializers.serialize(
        object.trigger,
        specifiedType: const FullType(RuleTriggerType),
      );
    }
    if (object.active != null) {
      yield r'active';
      yield serializers.serialize(
        object.active,
        specifiedType: const FullType(bool),
      );
    }
    if (object.strict != null) {
      yield r'strict';
      yield serializers.serialize(
        object.strict,
        specifiedType: const FullType(bool),
      );
    }
    if (object.stopProcessing != null) {
      yield r'stop_processing';
      yield serializers.serialize(
        object.stopProcessing,
        specifiedType: const FullType(bool),
      );
    }
    if (object.triggers != null) {
      yield r'triggers';
      yield serializers.serialize(
        object.triggers,
        specifiedType: const FullType(BuiltList, [FullType(RuleTriggerUpdate)]),
      );
    }
    if (object.actions != null) {
      yield r'actions';
      yield serializers.serialize(
        object.actions,
        specifiedType: const FullType(BuiltList, [FullType(RuleActionUpdate)]),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    RuleUpdate object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required RuleUpdateBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'title':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.title = valueDes;
          break;
        case r'description':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.description = valueDes;
          break;
        case r'rule_group_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.ruleGroupId = valueDes;
          break;
        case r'order':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.order = valueDes;
          break;
        case r'trigger':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(RuleTriggerType),
          ) as RuleTriggerType?;
          if (valueDes == null) continue;
          result.trigger = valueDes;
          break;
        case r'active':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.active = valueDes;
          break;
        case r'strict':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.strict = valueDes;
          break;
        case r'stop_processing':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.stopProcessing = valueDes;
          break;
        case r'triggers':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(RuleTriggerUpdate)]),
          ) as BuiltList<RuleTriggerUpdate>?;
          if (valueDes == null) continue;
          result.triggers.replace(valueDes);
          break;
        case r'actions':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(RuleActionUpdate)]),
          ) as BuiltList<RuleActionUpdate>?;
          if (valueDes == null) continue;
          result.actions.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  RuleUpdate deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = RuleUpdateBuilder();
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

