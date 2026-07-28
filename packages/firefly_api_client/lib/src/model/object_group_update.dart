//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'object_group_update.g.dart';

/// ObjectGroupUpdate
///
/// Properties:
/// * [title] 
/// * [order] - Order of the object group
@BuiltValue()
abstract class ObjectGroupUpdate implements Built<ObjectGroupUpdate, ObjectGroupUpdateBuilder> {
  @BuiltValueField(wireName: r'title')
  String get title;

  /// Order of the object group
  @BuiltValueField(wireName: r'order')
  int? get order;

  ObjectGroupUpdate._();

  factory ObjectGroupUpdate([void updates(ObjectGroupUpdateBuilder b)]) = _$ObjectGroupUpdate;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ObjectGroupUpdateBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ObjectGroupUpdate> get serializer => _$ObjectGroupUpdateSerializer();
}

class _$ObjectGroupUpdateSerializer implements PrimitiveSerializer<ObjectGroupUpdate> {
  @override
  final Iterable<Type> types = const [ObjectGroupUpdate, _$ObjectGroupUpdate];

  @override
  final String wireName = r'ObjectGroupUpdate';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ObjectGroupUpdate object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'title';
    yield serializers.serialize(
      object.title,
      specifiedType: const FullType(String),
    );
    if (object.order != null) {
      yield r'order';
      yield serializers.serialize(
        object.order,
        specifiedType: const FullType(int),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    ObjectGroupUpdate object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ObjectGroupUpdateBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'title':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.title = valueDes;
          break;
        case r'order':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.order = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ObjectGroupUpdate deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ObjectGroupUpdateBuilder();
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

