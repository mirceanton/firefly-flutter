//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'link_type.g.dart';

/// LinkType
///
/// Properties:
/// * [name] 
/// * [inward] 
/// * [outward] 
/// * [editable] 
@BuiltValue()
abstract class LinkType implements Built<LinkType, LinkTypeBuilder> {
  @BuiltValueField(wireName: r'name')
  String get name;

  @BuiltValueField(wireName: r'inward')
  String get inward;

  @BuiltValueField(wireName: r'outward')
  String get outward;

  @BuiltValueField(wireName: r'editable')
  bool? get editable;

  LinkType._();

  factory LinkType([void updates(LinkTypeBuilder b)]) = _$LinkType;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(LinkTypeBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<LinkType> get serializer => _$LinkTypeSerializer();
}

class _$LinkTypeSerializer implements PrimitiveSerializer<LinkType> {
  @override
  final Iterable<Type> types = const [LinkType, _$LinkType];

  @override
  final String wireName = r'LinkType';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    LinkType object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'name';
    yield serializers.serialize(
      object.name,
      specifiedType: const FullType(String),
    );
    yield r'inward';
    yield serializers.serialize(
      object.inward,
      specifiedType: const FullType(String),
    );
    yield r'outward';
    yield serializers.serialize(
      object.outward,
      specifiedType: const FullType(String),
    );
    if (object.editable != null) {
      yield r'editable';
      yield serializers.serialize(
        object.editable,
        specifiedType: const FullType(bool),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    LinkType object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required LinkTypeBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.name = valueDes;
          break;
        case r'inward':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.inward = valueDes;
          break;
        case r'outward':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.outward = valueDes;
          break;
        case r'editable':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.editable = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  LinkType deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = LinkTypeBuilder();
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

