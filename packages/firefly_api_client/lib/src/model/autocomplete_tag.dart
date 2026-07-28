//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'autocomplete_tag.g.dart';

/// AutocompleteTag
///
/// Properties:
/// * [id] 
/// * [name] - Name of the tag found by an auto-complete search.
/// * [tag] - Name of the tag found by an auto-complete search.
@BuiltValue()
abstract class AutocompleteTag implements Built<AutocompleteTag, AutocompleteTagBuilder> {
  @BuiltValueField(wireName: r'id')
  String get id;

  /// Name of the tag found by an auto-complete search.
  @BuiltValueField(wireName: r'name')
  String get name;

  /// Name of the tag found by an auto-complete search.
  @BuiltValueField(wireName: r'tag')
  String get tag;

  AutocompleteTag._();

  factory AutocompleteTag([void updates(AutocompleteTagBuilder b)]) = _$AutocompleteTag;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(AutocompleteTagBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<AutocompleteTag> get serializer => _$AutocompleteTagSerializer();
}

class _$AutocompleteTagSerializer implements PrimitiveSerializer<AutocompleteTag> {
  @override
  final Iterable<Type> types = const [AutocompleteTag, _$AutocompleteTag];

  @override
  final String wireName = r'AutocompleteTag';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    AutocompleteTag object, {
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
    yield r'tag';
    yield serializers.serialize(
      object.tag,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    AutocompleteTag object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required AutocompleteTagBuilder result,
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
        case r'tag':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.tag = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  AutocompleteTag deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = AutocompleteTagBuilder();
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

