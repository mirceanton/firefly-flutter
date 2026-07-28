//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:firefly_api_client/src/model/rule_action_keyword.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'rule_action.g.dart';

/// RuleAction
///
/// Properties:
/// * [id] 
/// * [createdAt] 
/// * [updatedAt] 
/// * [type] 
/// * [value] - The accompanying value the action will set, change or update. Can be empty, but for some types this value is mandatory.
/// * [order] - Order of the action
/// * [active] - If the action is active. Defaults to true.
/// * [stopProcessing] - When true, other actions will not be fired after this action has fired. Defaults to false.
@BuiltValue()
abstract class RuleAction implements Built<RuleAction, RuleActionBuilder> {
  @BuiltValueField(wireName: r'id')
  String? get id;

  @BuiltValueField(wireName: r'created_at')
  DateTime? get createdAt;

  @BuiltValueField(wireName: r'updated_at')
  DateTime? get updatedAt;

  @BuiltValueField(wireName: r'type')
  RuleActionKeyword get type;
  // enum typeEnum {  user_action,  set_category,  clear_category,  set_budget,  clear_budget,  add_tag,  remove_tag,  remove_all_tags,  set_description,  append_description,  prepend_description,  set_source_account,  set_destination_account,  set_notes,  append_notes,  prepend_notes,  clear_notes,  link_to_bill,  convert_withdrawal,  convert_deposit,  convert_transfer,  delete_transaction,  };

  /// The accompanying value the action will set, change or update. Can be empty, but for some types this value is mandatory.
  @BuiltValueField(wireName: r'value')
  String? get value;

  /// Order of the action
  @BuiltValueField(wireName: r'order')
  int? get order;

  /// If the action is active. Defaults to true.
  @BuiltValueField(wireName: r'active')
  bool? get active;

  /// When true, other actions will not be fired after this action has fired. Defaults to false.
  @BuiltValueField(wireName: r'stop_processing')
  bool? get stopProcessing;

  RuleAction._();

  factory RuleAction([void updates(RuleActionBuilder b)]) = _$RuleAction;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(RuleActionBuilder b) => b
      ..active = true
      ..stopProcessing = false;

  @BuiltValueSerializer(custom: true)
  static Serializer<RuleAction> get serializer => _$RuleActionSerializer();
}

class _$RuleActionSerializer implements PrimitiveSerializer<RuleAction> {
  @override
  final Iterable<Type> types = const [RuleAction, _$RuleAction];

  @override
  final String wireName = r'RuleAction';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    RuleAction object, {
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
      specifiedType: const FullType(RuleActionKeyword),
    );
    yield r'value';
    yield object.value == null ? null : serializers.serialize(
      object.value,
      specifiedType: const FullType.nullable(String),
    );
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
    RuleAction object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required RuleActionBuilder result,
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
            specifiedType: const FullType(RuleActionKeyword),
          ) as RuleActionKeyword;
          result.type = valueDes;
          break;
        case r'value':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.value = valueDes;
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
  RuleAction deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = RuleActionBuilder();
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

