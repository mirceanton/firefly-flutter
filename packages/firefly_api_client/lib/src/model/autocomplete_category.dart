//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'autocomplete_category.g.dart';

/// AutocompleteCategory
///
/// Properties:
/// * [id] 
/// * [name] - Name of the category found by an auto-complete search.
@BuiltValue()
abstract class AutocompleteCategory implements Built<AutocompleteCategory, AutocompleteCategoryBuilder> {
  @BuiltValueField(wireName: r'id')
  String get id;

  /// Name of the category found by an auto-complete search.
  @BuiltValueField(wireName: r'name')
  String get name;

  AutocompleteCategory._();

  factory AutocompleteCategory([void updates(AutocompleteCategoryBuilder b)]) = _$AutocompleteCategory;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(AutocompleteCategoryBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<AutocompleteCategory> get serializer => _$AutocompleteCategorySerializer();
}

class _$AutocompleteCategorySerializer implements PrimitiveSerializer<AutocompleteCategory> {
  @override
  final Iterable<Type> types = const [AutocompleteCategory, _$AutocompleteCategory];

  @override
  final String wireName = r'AutocompleteCategory';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    AutocompleteCategory object, {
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
  }

  @override
  Object serialize(
    Serializers serializers,
    AutocompleteCategory object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required AutocompleteCategoryBuilder result,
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
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  AutocompleteCategory deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = AutocompleteCategoryBuilder();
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

