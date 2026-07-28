//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:firefly_api_client/src/model/rule_action_keyword.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'rule_action_update.g.dart';

/// RuleActionUpdate
///
/// Properties:
/// * [type] 
/// * [value] - The accompanying value the action will set, change or update. Can be empty, but for some types this value is mandatory.
/// * [order] - Order of the action
/// * [active] - If the action is active.
/// * [stopProcessing] - When true, other actions will not be fired after this action has fired.
@BuiltValue()
abstract class RuleActionUpdate implements Built<RuleActionUpdate, RuleActionUpdateBuilder> {
  @BuiltValueField(wireName: r'type')
  RuleActionKeyword? get type;
  // enum typeEnum {  user_action,  set_category,  clear_category,  set_budget,  clear_budget,  add_tag,  remove_tag,  remove_all_tags,  set_description,  append_description,  prepend_description,  set_source_account,  set_destination_account,  set_notes,  append_notes,  prepend_notes,  clear_notes,  link_to_bill,  convert_withdrawal,  convert_deposit,  convert_transfer,  delete_transaction,  };

  /// The accompanying value the action will set, change or update. Can be empty, but for some types this value is mandatory.
  @BuiltValueField(wireName: r'value')
  String? get value;

  /// Order of the action
  @BuiltValueField(wireName: r'order')
  int? get order;

  /// If the action is active.
  @BuiltValueField(wireName: r'active')
  bool? get active;

  /// When true, other actions will not be fired after this action has fired.
  @BuiltValueField(wireName: r'stop_processing')
  bool? get stopProcessing;

  RuleActionUpdate._();

  factory RuleActionUpdate([void updates(RuleActionUpdateBuilder b)]) = _$RuleActionUpdate;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(RuleActionUpdateBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<RuleActionUpdate> get serializer => _$RuleActionUpdateSerializer();
}

class _$RuleActionUpdateSerializer implements PrimitiveSerializer<RuleActionUpdate> {
  @override
  final Iterable<Type> types = const [RuleActionUpdate, _$RuleActionUpdate];

  @override
  final String wireName = r'RuleActionUpdate';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    RuleActionUpdate object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.type != null) {
      yield r'type';
      yield serializers.serialize(
        object.type,
        specifiedType: const FullType(RuleActionKeyword),
      );
    }
    if (object.value != null) {
      yield r'value';
      yield serializers.serialize(
        object.value,
        specifiedType: const FullType.nullable(String),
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
    RuleActionUpdate object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required RuleActionUpdateBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'type':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(RuleActionKeyword),
          ) as RuleActionKeyword?;
          if (valueDes == null) continue;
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
  RuleActionUpdate deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = RuleActionUpdateBuilder();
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

