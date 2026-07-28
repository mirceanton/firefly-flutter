//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:firefly_api_client/src/model/category_read.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'category_single.g.dart';

/// CategorySingle
///
/// Properties:
/// * [data] 
@BuiltValue()
abstract class CategorySingle implements Built<CategorySingle, CategorySingleBuilder> {
  @BuiltValueField(wireName: r'data')
  CategoryRead get data;

  CategorySingle._();

  factory CategorySingle([void updates(CategorySingleBuilder b)]) = _$CategorySingle;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(CategorySingleBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<CategorySingle> get serializer => _$CategorySingleSerializer();
}

class _$CategorySingleSerializer implements PrimitiveSerializer<CategorySingle> {
  @override
  final Iterable<Type> types = const [CategorySingle, _$CategorySingle];

  @override
  final String wireName = r'CategorySingle';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    CategorySingle object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'data';
    yield serializers.serialize(
      object.data,
      specifiedType: const FullType(CategoryRead),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    CategorySingle object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required CategorySingleBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'data':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(CategoryRead),
          ) as CategoryRead;
          result.data.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  CategorySingle deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = CategorySingleBuilder();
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

