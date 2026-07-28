//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:firefly_api_client/src/model/recurrence_repetition_type.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'recurrence_repetition.g.dart';

/// RecurrenceRepetition
///
/// Properties:
/// * [id] 
/// * [createdAt] 
/// * [updatedAt] 
/// * [type] 
/// * [moment] - Information that defined the type of repetition. - For 'daily', this is empty. - For 'weekly', it is day of the week between 1 and 7 (Monday - Sunday). - For 'ndom', it is '1,2' or '4,5' or something else, where the first number is the week in the month, and the second number is the day in the week (between 1 and 7). '2,3' means: the 2nd Wednesday of the month - For 'monthly' it is the day of the month (1 - 31) - For yearly, it is a full date, ie '2026-07-01'. The year you use does not matter. 
/// * [skip] - How many occurrences to skip. 0 means skip nothing. 1 means every other.
/// * [weekend] - How to respond when the recurring transaction falls in the weekend. Possible values: 1. Do nothing, just create it 2. Create no transaction. 3. Skip to the previous Friday. 4. Skip to the next Monday. 
/// * [description] - Auto-generated repetition description.
/// * [occurrences] - Array of future dates when the repetition will apply to. Auto generated.
@BuiltValue()
abstract class RecurrenceRepetition implements Built<RecurrenceRepetition, RecurrenceRepetitionBuilder> {
  @BuiltValueField(wireName: r'id')
  String? get id;

  @BuiltValueField(wireName: r'created_at')
  DateTime? get createdAt;

  @BuiltValueField(wireName: r'updated_at')
  DateTime? get updatedAt;

  @BuiltValueField(wireName: r'type')
  RecurrenceRepetitionType get type;
  // enum typeEnum {  daily,  weekly,  ndom,  monthly,  yearly,  };

  /// Information that defined the type of repetition. - For 'daily', this is empty. - For 'weekly', it is day of the week between 1 and 7 (Monday - Sunday). - For 'ndom', it is '1,2' or '4,5' or something else, where the first number is the week in the month, and the second number is the day in the week (between 1 and 7). '2,3' means: the 2nd Wednesday of the month - For 'monthly' it is the day of the month (1 - 31) - For yearly, it is a full date, ie '2026-07-01'. The year you use does not matter. 
  @BuiltValueField(wireName: r'moment')
  String get moment;

  /// How many occurrences to skip. 0 means skip nothing. 1 means every other.
  @BuiltValueField(wireName: r'skip')
  int? get skip;

  /// How to respond when the recurring transaction falls in the weekend. Possible values: 1. Do nothing, just create it 2. Create no transaction. 3. Skip to the previous Friday. 4. Skip to the next Monday. 
  @BuiltValueField(wireName: r'weekend')
  int? get weekend;

  /// Auto-generated repetition description.
  @BuiltValueField(wireName: r'description')
  String? get description;

  /// Array of future dates when the repetition will apply to. Auto generated.
  @BuiltValueField(wireName: r'occurrences')
  BuiltList<DateTime>? get occurrences;

  RecurrenceRepetition._();

  factory RecurrenceRepetition([void updates(RecurrenceRepetitionBuilder b)]) = _$RecurrenceRepetition;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(RecurrenceRepetitionBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<RecurrenceRepetition> get serializer => _$RecurrenceRepetitionSerializer();
}

class _$RecurrenceRepetitionSerializer implements PrimitiveSerializer<RecurrenceRepetition> {
  @override
  final Iterable<Type> types = const [RecurrenceRepetition, _$RecurrenceRepetition];

  @override
  final String wireName = r'RecurrenceRepetition';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    RecurrenceRepetition object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.id != null) {
      yield r'id';
      yield serializers.serialize(
        object.id,
        specifiedType: const FullType(String),
      );
    }
    if (object.createdAt != null) {
      yield r'created_at';
      yield serializers.serialize(
        object.createdAt,
        specifiedType: const FullType(DateTime),
      );
    }
    if (object.updatedAt != null) {
      yield r'updated_at';
      yield serializers.serialize(
        object.updatedAt,
        specifiedType: const FullType(DateTime),
      );
    }
    yield r'type';
    yield serializers.serialize(
      object.type,
      specifiedType: const FullType(RecurrenceRepetitionType),
    );
    yield r'moment';
    yield serializers.serialize(
      object.moment,
      specifiedType: const FullType(String),
    );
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
    if (object.description != null) {
      yield r'description';
      yield serializers.serialize(
        object.description,
        specifiedType: const FullType(String),
      );
    }
    if (object.occurrences != null) {
      yield r'occurrences';
      yield serializers.serialize(
        object.occurrences,
        specifiedType: const FullType(BuiltList, [FullType(DateTime)]),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    RecurrenceRepetition object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required RecurrenceRepetitionBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.id = valueDes;
          break;
        case r'created_at':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DateTime),
          ) as DateTime?;
          if (valueDes == null) continue;
          result.createdAt = valueDes;
          break;
        case r'updated_at':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DateTime),
          ) as DateTime?;
          if (valueDes == null) continue;
          result.updatedAt = valueDes;
          break;
        case r'type':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(RecurrenceRepetitionType),
          ) as RecurrenceRepetitionType;
          result.type = valueDes;
          break;
        case r'moment':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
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
        case r'description':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.description = valueDes;
          break;
        case r'occurrences':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(DateTime)]),
          ) as BuiltList<DateTime>?;
          if (valueDes == null) continue;
          result.occurrences.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  RecurrenceRepetition deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = RecurrenceRepetitionBuilder();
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

