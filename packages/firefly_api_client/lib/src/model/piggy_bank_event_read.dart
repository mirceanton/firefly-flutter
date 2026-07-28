//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:firefly_api_client/src/model/piggy_bank_event_properties.dart';
import 'package:firefly_api_client/src/model/object_link.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'piggy_bank_event_read.g.dart';

/// PiggyBankEventRead
///
/// Properties:
/// * [type] - Immutable value
/// * [id] 
/// * [attributes] 
/// * [links] 
@BuiltValue()
abstract class PiggyBankEventRead implements Built<PiggyBankEventRead, PiggyBankEventReadBuilder> {
  /// Immutable value
  @BuiltValueField(wireName: r'type')
  String get type;

  @BuiltValueField(wireName: r'id')
  String get id;

  @BuiltValueField(wireName: r'attributes')
  PiggyBankEventProperties get attributes;

  @BuiltValueField(wireName: r'links')
  ObjectLink get links;

  PiggyBankEventRead._();

  factory PiggyBankEventRead([void updates(PiggyBankEventReadBuilder b)]) = _$PiggyBankEventRead;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(PiggyBankEventReadBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<PiggyBankEventRead> get serializer => _$PiggyBankEventReadSerializer();
}

class _$PiggyBankEventReadSerializer implements PrimitiveSerializer<PiggyBankEventRead> {
  @override
  final Iterable<Type> types = const [PiggyBankEventRead, _$PiggyBankEventRead];

  @override
  final String wireName = r'PiggyBankEventRead';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    PiggyBankEventRead object, {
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
      specifiedType: const FullType(PiggyBankEventProperties),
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
    PiggyBankEventRead object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required PiggyBankEventReadBuilder result,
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
            specifiedType: const FullType(PiggyBankEventProperties),
          ) as PiggyBankEventProperties;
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
  PiggyBankEventRead deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = PiggyBankEventReadBuilder();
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

