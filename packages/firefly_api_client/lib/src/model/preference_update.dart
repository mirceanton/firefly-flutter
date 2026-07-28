//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:firefly_api_client/src/model/polymorphic_property.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'preference_update.g.dart';

/// PreferenceUpdate
///
/// Properties:
/// * [data] 
@BuiltValue()
abstract class PreferenceUpdate implements Built<PreferenceUpdate, PreferenceUpdateBuilder> {
  @BuiltValueField(wireName: r'data')
  PolymorphicProperty get data;

  PreferenceUpdate._();

  factory PreferenceUpdate([void updates(PreferenceUpdateBuilder b)]) = _$PreferenceUpdate;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(PreferenceUpdateBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<PreferenceUpdate> get serializer => _$PreferenceUpdateSerializer();
}

class _$PreferenceUpdateSerializer implements PrimitiveSerializer<PreferenceUpdate> {
  @override
  final Iterable<Type> types = const [PreferenceUpdate, _$PreferenceUpdate];

  @override
  final String wireName = r'PreferenceUpdate';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    PreferenceUpdate object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'data';
    yield serializers.serialize(
      object.data,
      specifiedType: const FullType(PolymorphicProperty),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    PreferenceUpdate object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required PreferenceUpdateBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'data':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(PolymorphicProperty),
          ) as PolymorphicProperty;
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
  PreferenceUpdate deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = PreferenceUpdateBuilder();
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

