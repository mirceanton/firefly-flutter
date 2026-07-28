//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'autocomplete_object_group.g.dart';

/// AutocompleteObjectGroup
///
/// Properties:
/// * [id] 
/// * [title] - Title of the object group found by an auto-complete search.
/// * [name] - Title of the object group found by an auto-complete search.
@BuiltValue()
abstract class AutocompleteObjectGroup implements Built<AutocompleteObjectGroup, AutocompleteObjectGroupBuilder> {
  @BuiltValueField(wireName: r'id')
  String get id;

  /// Title of the object group found by an auto-complete search.
  @BuiltValueField(wireName: r'title')
  String get title;

  /// Title of the object group found by an auto-complete search.
  @BuiltValueField(wireName: r'name')
  String get name;

  AutocompleteObjectGroup._();

  factory AutocompleteObjectGroup([void updates(AutocompleteObjectGroupBuilder b)]) = _$AutocompleteObjectGroup;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(AutocompleteObjectGroupBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<AutocompleteObjectGroup> get serializer => _$AutocompleteObjectGroupSerializer();
}

class _$AutocompleteObjectGroupSerializer implements PrimitiveSerializer<AutocompleteObjectGroup> {
  @override
  final Iterable<Type> types = const [AutocompleteObjectGroup, _$AutocompleteObjectGroup];

  @override
  final String wireName = r'AutocompleteObjectGroup';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    AutocompleteObjectGroup object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(String),
    );
    yield r'title';
    yield serializers.serialize(
      object.title,
      specifiedType: const FullType(String),
    );
    yield r'name';
    yield serializers.serialize(
      object.name,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    AutocompleteObjectGroup object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required AutocompleteObjectGroupBuilder result,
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
        case r'title':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.title = valueDes;
          break;
        case r'name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.name = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  AutocompleteObjectGroup deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = AutocompleteObjectGroupBuilder();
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

