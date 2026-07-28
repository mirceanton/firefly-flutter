//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'autocomplete_recurrence.g.dart';

/// AutocompleteRecurrence
///
/// Properties:
/// * [id] 
/// * [name] - Name of the recurrence found by an auto-complete search.
/// * [description] - Description of the recurrence found by auto-complete.
/// * [active] - Is the recurring transaction active or not?
@BuiltValue()
abstract class AutocompleteRecurrence implements Built<AutocompleteRecurrence, AutocompleteRecurrenceBuilder> {
  @BuiltValueField(wireName: r'id')
  String get id;

  /// Name of the recurrence found by an auto-complete search.
  @BuiltValueField(wireName: r'name')
  String get name;

  /// Description of the recurrence found by auto-complete.
  @BuiltValueField(wireName: r'description')
  String? get description;

  /// Is the recurring transaction active or not?
  @BuiltValueField(wireName: r'active')
  bool? get active;

  AutocompleteRecurrence._();

  factory AutocompleteRecurrence([void updates(AutocompleteRecurrenceBuilder b)]) = _$AutocompleteRecurrence;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(AutocompleteRecurrenceBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<AutocompleteRecurrence> get serializer => _$AutocompleteRecurrenceSerializer();
}

class _$AutocompleteRecurrenceSerializer implements PrimitiveSerializer<AutocompleteRecurrence> {
  @override
  final Iterable<Type> types = const [AutocompleteRecurrence, _$AutocompleteRecurrence];

  @override
  final String wireName = r'AutocompleteRecurrence';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    AutocompleteRecurrence object, {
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
    AutocompleteRecurrence object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required AutocompleteRecurrenceBuilder result,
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
  AutocompleteRecurrence deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = AutocompleteRecurrenceBuilder();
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

