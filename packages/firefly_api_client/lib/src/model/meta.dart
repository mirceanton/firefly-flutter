//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:firefly_api_client/src/model/meta_pagination.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'meta.g.dart';

/// Meta
///
/// Properties:
/// * [pagination] 
@BuiltValue()
abstract class Meta implements Built<Meta, MetaBuilder> {
  @BuiltValueField(wireName: r'pagination')
  MetaPagination? get pagination;

  Meta._();

  factory Meta([void updates(MetaBuilder b)]) = _$Meta;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(MetaBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<Meta> get serializer => _$MetaSerializer();
}

class _$MetaSerializer implements PrimitiveSerializer<Meta> {
  @override
  final Iterable<Type> types = const [Meta, _$Meta];

  @override
  final String wireName = r'Meta';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    Meta object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.pagination != null) {
      yield r'pagination';
      yield serializers.serialize(
        object.pagination,
        specifiedType: const FullType(MetaPagination),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    Meta object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required MetaBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'pagination':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(MetaPagination),
          ) as MetaPagination?;
          if (valueDes == null) continue;
          result.pagination.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  Meta deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = MetaBuilder();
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

