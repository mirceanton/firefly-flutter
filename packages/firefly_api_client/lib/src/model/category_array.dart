//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:firefly_api_client/src/model/meta.dart';
import 'package:firefly_api_client/src/model/category_read.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'category_array.g.dart';

/// CategoryArray
///
/// Properties:
/// * [data] 
/// * [meta] 
@BuiltValue()
abstract class CategoryArray implements Built<CategoryArray, CategoryArrayBuilder> {
  @BuiltValueField(wireName: r'data')
  BuiltList<CategoryRead> get data;

  @BuiltValueField(wireName: r'meta')
  Meta get meta;

  CategoryArray._();

  factory CategoryArray([void updates(CategoryArrayBuilder b)]) = _$CategoryArray;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(CategoryArrayBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<CategoryArray> get serializer => _$CategoryArraySerializer();
}

class _$CategoryArraySerializer implements PrimitiveSerializer<CategoryArray> {
  @override
  final Iterable<Type> types = const [CategoryArray, _$CategoryArray];

  @override
  final String wireName = r'CategoryArray';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    CategoryArray object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'data';
    yield serializers.serialize(
      object.data,
      specifiedType: const FullType(BuiltList, [FullType(CategoryRead)]),
    );
    yield r'meta';
    yield serializers.serialize(
      object.meta,
      specifiedType: const FullType(Meta),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    CategoryArray object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required CategoryArrayBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'data':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(CategoryRead)]),
          ) as BuiltList<CategoryRead>;
          result.data.replace(valueDes);
          break;
        case r'meta':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(Meta),
          ) as Meta;
          result.meta.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  CategoryArray deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = CategoryArrayBuilder();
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

