//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:firefly_api_client/src/model/rule_trigger_keyword.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'rule_trigger.g.dart';

/// RuleTrigger
///
/// Properties:
/// * [id] 
/// * [createdAt] 
/// * [updatedAt] 
/// * [type] 
/// * [value] - The accompanying value the trigger responds to. This value is often mandatory, but this depends on the trigger.
/// * [prohibited] - If 'prohibited' is true, this rule trigger will be negated. 'Description is' will become 'Description is NOT' etc.
/// * [order] - Order of the trigger
/// * [active] - If the trigger is active. Defaults to true.
/// * [stopProcessing] - When true, other triggers will not be checked if this trigger was triggered. Defaults to false.
@BuiltValue()
abstract class RuleTrigger implements Built<RuleTrigger, RuleTriggerBuilder> {
  @BuiltValueField(wireName: r'id')
  String? get id;

  @BuiltValueField(wireName: r'created_at')
  DateTime? get createdAt;

  @BuiltValueField(wireName: r'updated_at')
  DateTime? get updatedAt;

  @BuiltValueField(wireName: r'type')
  RuleTriggerKeyword get type;
  // enum typeEnum {  from_account_starts,  from_account_ends,  from_account_is,  from_account_contains,  to_account_starts,  to_account_ends,  to_account_is,  to_account_contains,  amount_less,  amount_exactly,  amount_more,  description_starts,  description_ends,  description_contains,  description_is,  transaction_type,  category_is,  budget_is,  tag_is,  currency_is,  has_attachments,  has_no_category,  has_any_category,  has_no_budget,  has_any_budget,  has_no_tag,  has_any_tag,  notes_contains,  notes_starts,  notes_end,  notes_are,  no_notes,  any_notes,  source_account_is,  destination_account_is,  source_account_starts,  };

  /// The accompanying value the trigger responds to. This value is often mandatory, but this depends on the trigger.
  @BuiltValueField(wireName: r'value')
  String get value;

  /// If 'prohibited' is true, this rule trigger will be negated. 'Description is' will become 'Description is NOT' etc.
  @BuiltValueField(wireName: r'prohibited')
  bool? get prohibited;

  /// Order of the trigger
  @BuiltValueField(wireName: r'order')
  int? get order;

  /// If the trigger is active. Defaults to true.
  @BuiltValueField(wireName: r'active')
  bool? get active;

  /// When true, other triggers will not be checked if this trigger was triggered. Defaults to false.
  @BuiltValueField(wireName: r'stop_processing')
  bool? get stopProcessing;

  RuleTrigger._();

  factory RuleTrigger([void updates(RuleTriggerBuilder b)]) = _$RuleTrigger;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(RuleTriggerBuilder b) => b
      ..prohibited = false
      ..active = true
      ..stopProcessing = false;

  @BuiltValueSerializer(custom: true)
  static Serializer<RuleTrigger> get serializer => _$RuleTriggerSerializer();
}

class _$RuleTriggerSerializer implements PrimitiveSerializer<RuleTrigger> {
  @override
  final Iterable<Type> types = const [RuleTrigger, _$RuleTrigger];

  @override
  final String wireName = r'RuleTrigger';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    RuleTrigger object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.id != null) {
      yield r'id';
      yield serializers.serialize(
        object.id,
        specifiedType: const FullType(String),
      );
    }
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
    yield r'type';
    yield serializers.serialize(
      object.type,
      specifiedType: const FullType(RuleTriggerKeyword),
    );
    yield r'value';
    yield serializers.serialize(
      object.value,
      specifiedType: const FullType(String),
    );
    if (object.prohibited != null) {
      yield r'prohibited';
      yield serializers.serialize(
        object.prohibited,
        specifiedType: const FullType(bool),
      );
    }
    if (object.order != null) {
      yield r'order';
      yield serializers.serialize(
        object.order,
        specifiedType: const FullType(int),
      );
    }
    if (object.active != null) {
      yield r'active';
      yield serializers.serialize(
        object.active,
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
  }

  @override
  Object serialize(
    Serializers serializers,
    RuleTrigger object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required RuleTriggerBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.id = valueDes;
          break;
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
        case r'type':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(RuleTriggerKeyword),
          ) as RuleTriggerKeyword;
          result.type = valueDes;
          break;
        case r'value':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.value = valueDes;
          break;
        case r'prohibited':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.prohibited = valueDes;
          break;
        case r'order':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.order = valueDes;
          break;
        case r'active':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.active = valueDes;
          break;
        case r'stop_processing':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.stopProcessing = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  RuleTrigger deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = RuleTriggerBuilder();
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

