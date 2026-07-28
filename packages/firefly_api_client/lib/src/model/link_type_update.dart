//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'link_type_update.g.dart';

/// LinkTypeUpdate
///
/// Properties:
/// * [name] 
/// * [inward] 
/// * [outward] 
@BuiltValue()
abstract class LinkTypeUpdate implements Built<LinkTypeUpdate, LinkTypeUpdateBuilder> {
  @BuiltValueField(wireName: r'name')
  String? get name;

  @BuiltValueField(wireName: r'inward')
  String? get inward;

  @BuiltValueField(wireName: r'outward')
  String? get outward;

  LinkTypeUpdate._();

  factory LinkTypeUpdate([void updates(LinkTypeUpdateBuilder b)]) = _$LinkTypeUpdate;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(LinkTypeUpdateBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<LinkTypeUpdate> get serializer => _$LinkTypeUpdateSerializer();
}

class _$LinkTypeUpdateSerializer implements PrimitiveSerializer<LinkTypeUpdate> {
  @override
  final Iterable<Type> types = const [LinkTypeUpdate, _$LinkTypeUpdate];

  @override
  final String wireName = r'LinkTypeUpdate';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    LinkTypeUpdate object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.name != null) {
      yield r'name';
      yield serializers.serialize(
        object.name,
        specifiedType: const FullType(String),
      );
    }
    if (object.inward != null) {
      yield r'inward';
      yield serializers.serialize(
        object.inward,
        specifiedType: const FullType(String),
      );
    }
    if (object.outward != null) {
      yield r'outward';
      yield serializers.serialize(
        object.outward,
        specifiedType: const FullType(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    LinkTypeUpdate object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required LinkTypeUpdateBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.name = valueDes;
          break;
        case r'inward':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.inward = valueDes;
          break;
        case r'outward':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.outward = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  LinkTypeUpdate deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = LinkTypeUpdateBuilder();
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

