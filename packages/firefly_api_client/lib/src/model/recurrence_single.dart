//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:firefly_api_client/src/model/recurrence_read.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'recurrence_single.g.dart';

/// RecurrenceSingle
///
/// Properties:
/// * [data] 
@BuiltValue()
abstract class RecurrenceSingle implements Built<RecurrenceSingle, RecurrenceSingleBuilder> {
  @BuiltValueField(wireName: r'data')
  RecurrenceRead get data;

  RecurrenceSingle._();

  factory RecurrenceSingle([void updates(RecurrenceSingleBuilder b)]) = _$RecurrenceSingle;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(RecurrenceSingleBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<RecurrenceSingle> get serializer => _$RecurrenceSingleSerializer();
}

class _$RecurrenceSingleSerializer implements PrimitiveSerializer<RecurrenceSingle> {
  @override
  final Iterable<Type> types = const [RecurrenceSingle, _$RecurrenceSingle];

  @override
  final String wireName = r'RecurrenceSingle';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    RecurrenceSingle object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'data';
    yield serializers.serialize(
      object.data,
      specifiedType: const FullType(RecurrenceRead),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    RecurrenceSingle object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required RecurrenceSingleBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'data':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(RecurrenceRead),
          ) as RecurrenceRead;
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
  RecurrenceSingle deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = RecurrenceSingleBuilder();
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

