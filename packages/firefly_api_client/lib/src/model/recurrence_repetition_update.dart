//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:firefly_api_client/src/model/recurrence_repetition_type.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'recurrence_repetition_update.g.dart';

/// RecurrenceRepetitionUpdate
///
/// Properties:
/// * [type] 
/// * [moment] - Information that defined the type of repetition. - For 'daily', this is empty. - For 'weekly', it is day of the week between 1 and 7 (Monday - Sunday). - For 'ndom', it is '1,2' or '4,5' or something else, where the first number is the week in the month, and the second number is the day in the week (between 1 and 7). '2,3' means: the 2nd Wednesday of the month - For 'monthly' it is the day of the month (1 - 31) - For yearly, it is a full date, ie '2026-07-01'. The year you use does not matter. 
/// * [skip] - How many occurrences to skip. 0 means skip nothing. 1 means every other.
/// * [weekend] - How to respond when the recurring transaction falls in the weekend. Possible values: 1. Do nothing, just create it 2. Create no transaction. 3. Skip to the previous Friday. 4. Skip to the next Monday. 
@BuiltValue()
abstract class RecurrenceRepetitionUpdate implements Built<RecurrenceRepetitionUpdate, RecurrenceRepetitionUpdateBuilder> {
  @BuiltValueField(wireName: r'type')
  RecurrenceRepetitionType? get type;
  // enum typeEnum {  daily,  weekly,  ndom,  monthly,  yearly,  };

  /// Information that defined the type of repetition. - For 'daily', this is empty. - For 'weekly', it is day of the week between 1 and 7 (Monday - Sunday). - For 'ndom', it is '1,2' or '4,5' or something else, where the first number is the week in the month, and the second number is the day in the week (between 1 and 7). '2,3' means: the 2nd Wednesday of the month - For 'monthly' it is the day of the month (1 - 31) - For yearly, it is a full date, ie '2026-07-01'. The year you use does not matter. 
  @BuiltValueField(wireName: r'moment')
  String? get moment;

  /// How many occurrences to skip. 0 means skip nothing. 1 means every other.
  @BuiltValueField(wireName: r'skip')
  int? get skip;

  /// How to respond when the recurring transaction falls in the weekend. Possible values: 1. Do nothing, just create it 2. Create no transaction. 3. Skip to the previous Friday. 4. Skip to the next Monday. 
  @BuiltValueField(wireName: r'weekend')
  int? get weekend;

  RecurrenceRepetitionUpdate._();

  factory RecurrenceRepetitionUpdate([void updates(RecurrenceRepetitionUpdateBuilder b)]) = _$RecurrenceRepetitionUpdate;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(RecurrenceRepetitionUpdateBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<RecurrenceRepetitionUpdate> get serializer => _$RecurrenceRepetitionUpdateSerializer();
}

class _$RecurrenceRepetitionUpdateSerializer implements PrimitiveSerializer<RecurrenceRepetitionUpdate> {
  @override
  final Iterable<Type> types = const [RecurrenceRepetitionUpdate, _$RecurrenceRepetitionUpdate];

  @override
  final String wireName = r'RecurrenceRepetitionUpdate';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    RecurrenceRepetitionUpdate object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.type != null) {
      yield r'type';
      yield serializers.serialize(
        object.type,
        specifiedType: const FullType(RecurrenceRepetitionType),
      );
    }
    if (object.moment != null) {
      yield r'moment';
      yield serializers.serialize(
        object.moment,
        specifiedType: const FullType(String),
      );
    }
    if (object.skip != null) {
      yield r'skip';
      yield serializers.serialize(
        object.skip,
        specifiedType: const FullType(int),
      );
    }
    if (object.weekend != null) {
      yield r'weekend';
      yield serializers.serialize(
        object.weekend,
        specifiedType: const FullType(int),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    RecurrenceRepetitionUpdate object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required RecurrenceRepetitionUpdateBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'type':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(RecurrenceRepetitionType),
          ) as RecurrenceRepetitionType?;
          if (valueDes == null) continue;
          result.type = valueDes;
          break;
        case r'moment':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.moment = valueDes;
          break;
        case r'skip':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.skip = valueDes;
          break;
        case r'weekend':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.weekend = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  RecurrenceRepetitionUpdate deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = RecurrenceRepetitionUpdateBuilder();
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

