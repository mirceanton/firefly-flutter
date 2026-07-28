//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'autocomplete_budget.g.dart';

/// AutocompleteBudget
///
/// Properties:
/// * [id] 
/// * [name] - Name of the budget found by an auto-complete search.
/// * [active] - Is the budget active or not?
@BuiltValue()
abstract class AutocompleteBudget implements Built<AutocompleteBudget, AutocompleteBudgetBuilder> {
  @BuiltValueField(wireName: r'id')
  String get id;

  /// Name of the budget found by an auto-complete search.
  @BuiltValueField(wireName: r'name')
  String get name;

  /// Is the budget active or not?
  @BuiltValueField(wireName: r'active')
  bool? get active;

  AutocompleteBudget._();

  factory AutocompleteBudget([void updates(AutocompleteBudgetBuilder b)]) = _$AutocompleteBudget;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(AutocompleteBudgetBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<AutocompleteBudget> get serializer => _$AutocompleteBudgetSerializer();
}

class _$AutocompleteBudgetSerializer implements PrimitiveSerializer<AutocompleteBudget> {
  @override
  final Iterable<Type> types = const [AutocompleteBudget, _$AutocompleteBudget];

  @override
  final String wireName = r'AutocompleteBudget';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    AutocompleteBudget object, {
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
    AutocompleteBudget object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required AutocompleteBudgetBuilder result,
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
  AutocompleteBudget deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = AutocompleteBudgetBuilder();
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

