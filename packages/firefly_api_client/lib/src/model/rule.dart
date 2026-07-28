//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:firefly_api_client/src/model/rule_trigger.dart';
import 'package:firefly_api_client/src/model/rule_action.dart';
import 'package:built_collection/built_collection.dart';
import 'package:firefly_api_client/src/model/rule_trigger_type.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'rule.g.dart';

/// Rule
///
/// Properties:
/// * [createdAt] 
/// * [updatedAt] 
/// * [title] 
/// * [description] 
/// * [ruleGroupId] - ID of the rule group under which the rule must be stored. Either this field or rule_group_title is mandatory.
/// * [ruleGroupTitle] - Title of the rule group under which the rule must be stored. Either this field or rule_group_id is mandatory.
/// * [order] 
/// * [trigger] 
/// * [active] - Whether or not the rule is even active. Default is true.
/// * [strict] - If the rule is set to be strict, ALL triggers must hit in order for the rule to fire. Otherwise, just one is enough. Default value is true.
/// * [stopProcessing] - If this value is true and the rule is triggered, other rules  after this one in the group will be skipped. Default value is false.
/// * [triggers] 
/// * [actions] 
@BuiltValue()
abstract class Rule implements Built<Rule, RuleBuilder> {
  @BuiltValueField(wireName: r'created_at')
  DateTime? get createdAt;

  @BuiltValueField(wireName: r'updated_at')
  DateTime? get updatedAt;

  @BuiltValueField(wireName: r'title')
  String get title;

  @BuiltValueField(wireName: r'description')
  String? get description;

  /// ID of the rule group under which the rule must be stored. Either this field or rule_group_title is mandatory.
  @BuiltValueField(wireName: r'rule_group_id')
  String get ruleGroupId;

  /// Title of the rule group under which the rule must be stored. Either this field or rule_group_id is mandatory.
  @BuiltValueField(wireName: r'rule_group_title')
  String? get ruleGroupTitle;

  @BuiltValueField(wireName: r'order')
  int? get order;

  @BuiltValueField(wireName: r'trigger')
  RuleTriggerType get trigger;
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
  BuiltList<RuleTrigger> get triggers;

  @BuiltValueField(wireName: r'actions')
  BuiltList<RuleAction> get actions;

  Rule._();

  factory Rule([void updates(RuleBuilder b)]) = _$Rule;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(RuleBuilder b) => b
      ..active = true
      ..stopProcessing = false;

  @BuiltValueSerializer(custom: true)
  static Serializer<Rule> get serializer => _$RuleSerializer();
}

class _$RuleSerializer implements PrimitiveSerializer<Rule> {
  @override
  final Iterable<Type> types = const [Rule, _$Rule];

  @override
  final String wireName = r'Rule';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    Rule object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.createdAt != null) {
      yield r'created_at';
      yield serializers.serialize(
        object.createdAt,
        specifiedType: const FullType(DateTime),
      );
    }
    if (object.updatedAt != null) {
      yield r'updated_at';
      yield serializers.serialize(
        object.updatedAt,
        specifiedType: const FullType(DateTime),
      );
    }
    yield r'title';
    yield serializers.serialize(
      object.title,
      specifiedType: const FullType(String),
    );
    if (object.description != null) {
      yield r'description';
      yield serializers.serialize(
        object.description,
        specifiedType: const FullType(String),
      );
    }
    yield r'rule_group_id';
    yield serializers.serialize(
      object.ruleGroupId,
      specifiedType: const FullType(String),
    );
    if (object.ruleGroupTitle != null) {
      yield r'rule_group_title';
      yield serializers.serialize(
        object.ruleGroupTitle,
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
    yield r'trigger';
    yield serializers.serialize(
      object.trigger,
      specifiedType: const FullType(RuleTriggerType),
    );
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
    yield r'triggers';
    yield serializers.serialize(
      object.triggers,
      specifiedType: const FullType(BuiltList, [FullType(RuleTrigger)]),
    );
    yield r'actions';
    yield serializers.serialize(
      object.actions,
      specifiedType: const FullType(BuiltList, [FullType(RuleAction)]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    Rule object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required RuleBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'created_at':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DateTime),
          ) as DateTime?;
          if (valueDes == null) continue;
          result.createdAt = valueDes;
          break;
        case r'updated_at':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DateTime),
          ) as DateTime?;
          if (valueDes == null) continue;
          result.updatedAt = valueDes;
          break;
        case r'title':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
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
            specifiedType: const FullType(String),
          ) as String;
          result.ruleGroupId = valueDes;
          break;
        case r'rule_group_title':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.ruleGroupTitle = valueDes;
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
            specifiedType: const FullType(RuleTriggerType),
          ) as RuleTriggerType;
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
            specifiedType: const FullType(BuiltList, [FullType(RuleTrigger)]),
          ) as BuiltList<RuleTrigger>;
          result.triggers.replace(valueDes);
          break;
        case r'actions':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(RuleAction)]),
          ) as BuiltList<RuleAction>;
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
  Rule deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = RuleBuilder();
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

