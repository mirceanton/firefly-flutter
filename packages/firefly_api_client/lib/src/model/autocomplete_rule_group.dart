//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'autocomplete_rule_group.g.dart';

/// AutocompleteRuleGroup
///
/// Properties:
/// * [id] 
/// * [name] - Name of the rule group found by an auto-complete search.
/// * [description] - Description of the rule group found by auto-complete.
/// * [active] - Is the bill active or not?
@BuiltValue()
abstract class AutocompleteRuleGroup implements Built<AutocompleteRuleGroup, AutocompleteRuleGroupBuilder> {
  @BuiltValueField(wireName: r'id')
  String get id;

  /// Name of the rule group found by an auto-complete search.
  @BuiltValueField(wireName: r'name')
  String get name;

  /// Description of the rule group found by auto-complete.
  @BuiltValueField(wireName: r'description')
  String? get description;

  /// Is the bill active or not?
  @BuiltValueField(wireName: r'active')
  bool? get active;

  AutocompleteRuleGroup._();

  factory AutocompleteRuleGroup([void updates(AutocompleteRuleGroupBuilder b)]) = _$AutocompleteRuleGroup;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(AutocompleteRuleGroupBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<AutocompleteRuleGroup> get serializer => _$AutocompleteRuleGroupSerializer();
}

class _$AutocompleteRuleGroupSerializer implements PrimitiveSerializer<AutocompleteRuleGroup> {
  @override
  final Iterable<Type> types = const [AutocompleteRuleGroup, _$AutocompleteRuleGroup];

  @override
  final String wireName = r'AutocompleteRuleGroup';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    AutocompleteRuleGroup object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(String),
    );
    yield r'name';
    yield serializers.serialize(
      object.name,
      specifiedType: const FullType(String),
    );
    if (object.description != null) {
      yield r'description';
      yield serializers.serialize(
        object.description,
        specifiedType: const FullType(String),
      );
    }
    if (object.active != null) {
      yield r'active';
      yield serializers.serialize(
        object.active,
        specifiedType: const FullType(bool),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    AutocompleteRuleGroup object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required AutocompleteRuleGroupBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.id = valueDes;
          break;
        case r'name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.name = valueDes;
          break;
        case r'description':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.description = valueDes;
          break;
        case r'active':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.active = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  AutocompleteRuleGroup deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = AutocompleteRuleGroupBuilder();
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

