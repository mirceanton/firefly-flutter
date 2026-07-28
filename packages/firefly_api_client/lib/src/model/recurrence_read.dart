//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:firefly_api_client/src/model/recurrence_properties.dart';
import 'package:firefly_api_client/src/model/object_link.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'recurrence_read.g.dart';

/// RecurrenceRead
///
/// Properties:
/// * [type] - Immutable value
/// * [id] 
/// * [attributes] 
/// * [links] 
@BuiltValue()
abstract class RecurrenceRead implements Built<RecurrenceRead, RecurrenceReadBuilder> {
  /// Immutable value
  @BuiltValueField(wireName: r'type')
  String get type;

  @BuiltValueField(wireName: r'id')
  String get id;

  @BuiltValueField(wireName: r'attributes')
  RecurrenceProperties get attributes;

  @BuiltValueField(wireName: r'links')
  ObjectLink get links;

  RecurrenceRead._();

  factory RecurrenceRead([void updates(RecurrenceReadBuilder b)]) = _$RecurrenceRead;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(RecurrenceReadBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<RecurrenceRead> get serializer => _$RecurrenceReadSerializer();
}

class _$RecurrenceReadSerializer implements PrimitiveSerializer<RecurrenceRead> {
  @override
  final Iterable<Type> types = const [RecurrenceRead, _$RecurrenceRead];

  @override
  final String wireName = r'RecurrenceRead';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    RecurrenceRead object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'type';
    yield serializers.serialize(
      object.type,
      specifiedType: const FullType(String),
    );
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(String),
    );
    yield r'attributes';
    yield serializers.serialize(
      object.attributes,
      specifiedType: const FullType(RecurrenceProperties),
    );
    yield r'links';
    yield serializers.serialize(
      object.links,
      specifiedType: const FullType(ObjectLink),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    RecurrenceRead object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required RecurrenceReadBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'type':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.type = valueDes;
          break;
        case r'id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.id = valueDes;
          break;
        case r'attributes':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(RecurrenceProperties),
          ) as RecurrenceProperties;
          result.attributes.replace(valueDes);
          break;
        case r'links':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(ObjectLink),
          ) as ObjectLink;
          result.links.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  RecurrenceRead deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = RecurrenceReadBuilder();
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

