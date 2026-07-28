//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:firefly_api_client/src/model/date.dart';
import 'package:firefly_api_client/src/model/recurrence_transaction.dart';
import 'package:firefly_api_client/src/model/recurrence_transaction_type.dart';
import 'package:firefly_api_client/src/model/recurrence_repetition.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'recurrence_properties.g.dart';

/// RecurrenceProperties
///
/// Properties:
/// * [createdAt] 
/// * [updatedAt] 
/// * [type] 
/// * [title] 
/// * [description] - Not to be confused with the description of the actual transaction(s) being created.
/// * [firstDate] - First time the recurring transaction will fire. Must be after today.
/// * [latestDate] - Last time the recurring transaction has fired.
/// * [repeatUntil] - Date until the recurring transaction can fire. Use either this field or repetitions.
/// * [applyRules] - Whether or not to fire the rules after the creation of a transaction.
/// * [active] - If the recurrence is even active.
/// * [nrOfRepetitions] - Max number of created transactions. Use either this field or repeat_until.
/// * [notes] 
/// * [repetitions] 
/// * [transactions] 
@BuiltValue()
abstract class RecurrenceProperties implements Built<RecurrenceProperties, RecurrencePropertiesBuilder> {
  @BuiltValueField(wireName: r'created_at')
  DateTime? get createdAt;

  @BuiltValueField(wireName: r'updated_at')
  DateTime? get updatedAt;

  @BuiltValueField(wireName: r'type')
  RecurrenceTransactionType? get type;
  // enum typeEnum {  withdrawal,  transfer,  deposit,  };

  @BuiltValueField(wireName: r'title')
  String? get title;

  /// Not to be confused with the description of the actual transaction(s) being created.
  @BuiltValueField(wireName: r'description')
  String? get description;

  /// First time the recurring transaction will fire. Must be after today.
  @BuiltValueField(wireName: r'first_date')
  Date? get firstDate;

  /// Last time the recurring transaction has fired.
  @BuiltValueField(wireName: r'latest_date')
  Date? get latestDate;

  /// Date until the recurring transaction can fire. Use either this field or repetitions.
  @BuiltValueField(wireName: r'repeat_until')
  Date? get repeatUntil;

  /// Whether or not to fire the rules after the creation of a transaction.
  @BuiltValueField(wireName: r'apply_rules')
  bool? get applyRules;

  /// If the recurrence is even active.
  @BuiltValueField(wireName: r'active')
  bool? get active;

  /// Max number of created transactions. Use either this field or repeat_until.
  @BuiltValueField(wireName: r'nr_of_repetitions')
  int? get nrOfRepetitions;

  @BuiltValueField(wireName: r'notes')
  String? get notes;

  @BuiltValueField(wireName: r'repetitions')
  BuiltList<RecurrenceRepetition>? get repetitions;

  @BuiltValueField(wireName: r'transactions')
  BuiltList<RecurrenceTransaction>? get transactions;

  RecurrenceProperties._();

  factory RecurrenceProperties([void updates(RecurrencePropertiesBuilder b)]) = _$RecurrenceProperties;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(RecurrencePropertiesBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<RecurrenceProperties> get serializer => _$RecurrencePropertiesSerializer();
}

class _$RecurrencePropertiesSerializer implements PrimitiveSerializer<RecurrenceProperties> {
  @override
  final Iterable<Type> types = const [RecurrenceProperties, _$RecurrenceProperties];

  @override
  final String wireName = r'RecurrenceProperties';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    RecurrenceProperties object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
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
    if (object.type != null) {
      yield r'type';
      yield serializers.serialize(
        object.type,
        specifiedType: const FullType(RecurrenceTransactionType),
      );
    }
    if (object.title != null) {
      yield r'title';
      yield serializers.serialize(
        object.title,
        specifiedType: const FullType(String),
      );
    }
    if (object.description != null) {
      yield r'description';
      yield serializers.serialize(
        object.description,
        specifiedType: const FullType(String),
      );
    }
    if (object.firstDate != null) {
      yield r'first_date';
      yield serializers.serialize(
        object.firstDate,
        specifiedType: const FullType(Date),
      );
    }
    if (object.latestDate != null) {
      yield r'latest_date';
      yield serializers.serialize(
        object.latestDate,
        specifiedType: const FullType.nullable(Date),
      );
    }
    if (object.repeatUntil != null) {
      yield r'repeat_until';
      yield serializers.serialize(
        object.repeatUntil,
        specifiedType: const FullType.nullable(Date),
      );
    }
    if (object.applyRules != null) {
      yield r'apply_rules';
      yield serializers.serialize(
        object.applyRules,
        specifiedType: const FullType(bool),
      );
    }
    if (object.active != null) {
      yield r'active';
      yield serializers.serialize(
        object.active,
        specifiedType: const FullType(bool),
      );
    }
    if (object.nrOfRepetitions != null) {
      yield r'nr_of_repetitions';
      yield serializers.serialize(
        object.nrOfRepetitions,
        specifiedType: const FullType.nullable(int),
      );
    }
    if (object.notes != null) {
      yield r'notes';
      yield serializers.serialize(
        object.notes,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.repetitions != null) {
      yield r'repetitions';
      yield serializers.serialize(
        object.repetitions,
        specifiedType: const FullType(BuiltList, [FullType(RecurrenceRepetition)]),
      );
    }
    if (object.transactions != null) {
      yield r'transactions';
      yield serializers.serialize(
        object.transactions,
        specifiedType: const FullType(BuiltList, [FullType(RecurrenceTransaction)]),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    RecurrenceProperties object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required RecurrencePropertiesBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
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
            specifiedType: const FullType.nullable(RecurrenceTransactionType),
          ) as RecurrenceTransactionType?;
          if (valueDes == null) continue;
          result.type = valueDes;
          break;
        case r'title':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.title = valueDes;
          break;
        case r'description':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.description = valueDes;
          break;
        case r'first_date':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(Date),
          ) as Date?;
          if (valueDes == null) continue;
          result.firstDate = valueDes;
          break;
        case r'latest_date':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(Date),
          ) as Date?;
          if (valueDes == null) continue;
          result.latestDate = valueDes;
          break;
        case r'repeat_until':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(Date),
          ) as Date?;
          if (valueDes == null) continue;
          result.repeatUntil = valueDes;
          break;
        case r'apply_rules':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.applyRules = valueDes;
          break;
        case r'active':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.active = valueDes;
          break;
        case r'nr_of_repetitions':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.nrOfRepetitions = valueDes;
          break;
        case r'notes':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.notes = valueDes;
          break;
        case r'repetitions':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(RecurrenceRepetition)]),
          ) as BuiltList<RecurrenceRepetition>?;
          if (valueDes == null) continue;
          result.repetitions.replace(valueDes);
          break;
        case r'transactions':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(RecurrenceTransaction)]),
          ) as BuiltList<RecurrenceTransaction>?;
          if (valueDes == null) continue;
          result.transactions.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  RecurrenceProperties deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = RecurrencePropertiesBuilder();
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

