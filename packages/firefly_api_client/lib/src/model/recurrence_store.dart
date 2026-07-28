//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:firefly_api_client/src/model/recurrence_repetition_store.dart';
import 'package:firefly_api_client/src/model/date.dart';
import 'package:firefly_api_client/src/model/recurrence_transaction_type.dart';
import 'package:firefly_api_client/src/model/recurrence_transaction_store.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'recurrence_store.g.dart';

/// RecurrenceStore
///
/// Properties:
/// * [type] 
/// * [title] 
/// * [description] - Not to be confused with the description of the actual transaction(s) being created.
/// * [firstDate] - First time the recurring transaction will fire. Must be after today.
/// * [repeatUntil] - Date until the recurring transaction can fire. Use either this field or repetitions.
/// * [nrOfRepetitions] - Max number of created transactions. Use either this field or repeat_until.
/// * [applyRules] - Whether or not to fire the rules after the creation of a transaction.
/// * [active] - If the recurrence is even active.
/// * [notes] 
/// * [repetitions] 
/// * [transactions] 
@BuiltValue()
abstract class RecurrenceStore implements Built<RecurrenceStore, RecurrenceStoreBuilder> {
  @BuiltValueField(wireName: r'type')
  RecurrenceTransactionType get type;
  // enum typeEnum {  withdrawal,  transfer,  deposit,  };

  @BuiltValueField(wireName: r'title')
  String get title;

  /// Not to be confused with the description of the actual transaction(s) being created.
  @BuiltValueField(wireName: r'description')
  String? get description;

  /// First time the recurring transaction will fire. Must be after today.
  @BuiltValueField(wireName: r'first_date')
  Date get firstDate;

  /// Date until the recurring transaction can fire. Use either this field or repetitions.
  @BuiltValueField(wireName: r'repeat_until')
  Date? get repeatUntil;

  /// Max number of created transactions. Use either this field or repeat_until.
  @BuiltValueField(wireName: r'nr_of_repetitions')
  int? get nrOfRepetitions;

  /// Whether or not to fire the rules after the creation of a transaction.
  @BuiltValueField(wireName: r'apply_rules')
  bool? get applyRules;

  /// If the recurrence is even active.
  @BuiltValueField(wireName: r'active')
  bool? get active;

  @BuiltValueField(wireName: r'notes')
  String? get notes;

  @BuiltValueField(wireName: r'repetitions')
  BuiltList<RecurrenceRepetitionStore> get repetitions;

  @BuiltValueField(wireName: r'transactions')
  BuiltList<RecurrenceTransactionStore> get transactions;

  RecurrenceStore._();

  factory RecurrenceStore([void updates(RecurrenceStoreBuilder b)]) = _$RecurrenceStore;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(RecurrenceStoreBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<RecurrenceStore> get serializer => _$RecurrenceStoreSerializer();
}

class _$RecurrenceStoreSerializer implements PrimitiveSerializer<RecurrenceStore> {
  @override
  final Iterable<Type> types = const [RecurrenceStore, _$RecurrenceStore];

  @override
  final String wireName = r'RecurrenceStore';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    RecurrenceStore object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'type';
    yield serializers.serialize(
      object.type,
      specifiedType: const FullType(RecurrenceTransactionType),
    );
    yield r'title';
    yield serializers.serialize(
      object.title,
      specifiedType: const FullType(String),
    );
    if (object.description != null) {
      yield r'description';
      yield serializers.serialize(
        object.description,
        specifiedType: const FullType(String),
      );
    }
    yield r'first_date';
    yield serializers.serialize(
      object.firstDate,
      specifiedType: const FullType(Date),
    );
    yield r'repeat_until';
    yield object.repeatUntil == null ? null : serializers.serialize(
      object.repeatUntil,
      specifiedType: const FullType.nullable(Date),
    );
    if (object.nrOfRepetitions != null) {
      yield r'nr_of_repetitions';
      yield serializers.serialize(
        object.nrOfRepetitions,
        specifiedType: const FullType.nullable(int),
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
    if (object.notes != null) {
      yield r'notes';
      yield serializers.serialize(
        object.notes,
        specifiedType: const FullType.nullable(String),
      );
    }
    yield r'repetitions';
    yield serializers.serialize(
      object.repetitions,
      specifiedType: const FullType(BuiltList, [FullType(RecurrenceRepetitionStore)]),
    );
    yield r'transactions';
    yield serializers.serialize(
      object.transactions,
      specifiedType: const FullType(BuiltList, [FullType(RecurrenceTransactionStore)]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    RecurrenceStore object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required RecurrenceStoreBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'type':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(RecurrenceTransactionType),
          ) as RecurrenceTransactionType;
          result.type = valueDes;
          break;
        case r'title':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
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
            specifiedType: const FullType(Date),
          ) as Date;
          result.firstDate = valueDes;
          break;
        case r'repeat_until':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(Date),
          ) as Date?;
          if (valueDes == null) continue;
          result.repeatUntil = valueDes;
          break;
        case r'nr_of_repetitions':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.nrOfRepetitions = valueDes;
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
            specifiedType: const FullType(BuiltList, [FullType(RecurrenceRepetitionStore)]),
          ) as BuiltList<RecurrenceRepetitionStore>;
          result.repetitions.replace(valueDes);
          break;
        case r'transactions':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(RecurrenceTransactionStore)]),
          ) as BuiltList<RecurrenceTransactionStore>;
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
  RecurrenceStore deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = RecurrenceStoreBuilder();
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

