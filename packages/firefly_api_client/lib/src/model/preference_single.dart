//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:firefly_api_client/src/model/preference_read.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'preference_single.g.dart';

/// PreferenceSingle
///
/// Properties:
/// * [data] 
@BuiltValue()
abstract class PreferenceSingle implements Built<PreferenceSingle, PreferenceSingleBuilder> {
  @BuiltValueField(wireName: r'data')
  PreferenceRead get data;

  PreferenceSingle._();

  factory PreferenceSingle([void updates(PreferenceSingleBuilder b)]) = _$PreferenceSingle;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(PreferenceSingleBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<PreferenceSingle> get serializer => _$PreferenceSingleSerializer();
}

class _$PreferenceSingleSerializer implements PrimitiveSerializer<PreferenceSingle> {
  @override
  final Iterable<Type> types = const [PreferenceSingle, _$PreferenceSingle];

  @override
  final String wireName = r'PreferenceSingle';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    PreferenceSingle object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'data';
    yield serializers.serialize(
      object.data,
      specifiedType: const FullType(PreferenceRead),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    PreferenceSingle object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required PreferenceSingleBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'data':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(PreferenceRead),
          ) as PreferenceRead;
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
  PreferenceSingle deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = PreferenceSingleBuilder();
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

