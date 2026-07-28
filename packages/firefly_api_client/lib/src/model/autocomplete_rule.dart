//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'autocomplete_rule.g.dart';

/// AutocompleteRule
///
/// Properties:
/// * [id] 
/// * [name] - Name of the rule found by an auto-complete search.
/// * [description] - Description of the rule found by auto-complete.
/// * [active] - Is the bill active or not?
@BuiltValue()
abstract class AutocompleteRule implements Built<AutocompleteRule, AutocompleteRuleBuilder> {
  @BuiltValueField(wireName: r'id')
  String get id;

  /// Name of the rule found by an auto-complete search.
  @BuiltValueField(wireName: r'name')
  String get name;

  /// Description of the rule found by auto-complete.
  @BuiltValueField(wireName: r'description')
  String? get description;

  /// Is the bill active or not?
  @BuiltValueField(wireName: r'active')
  bool? get active;

  AutocompleteRule._();

  factory AutocompleteRule([void updates(AutocompleteRuleBuilder b)]) = _$AutocompleteRule;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(AutocompleteRuleBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<AutocompleteRule> get serializer => _$AutocompleteRuleSerializer();
}

class _$AutocompleteRuleSerializer implements PrimitiveSerializer<AutocompleteRule> {
  @override
  final Iterable<Type> types = const [AutocompleteRule, _$AutocompleteRule];

  @override
  final String wireName = r'AutocompleteRule';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    AutocompleteRule object, {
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
    AutocompleteRule object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required AutocompleteRuleBuilder result,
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
  AutocompleteRule deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = AutocompleteRuleBuilder();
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

