//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:firefly_api_client/src/model/date.dart';
import 'package:firefly_api_client/src/model/piggy_bank_account_store.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'piggy_bank_store.g.dart';

/// PiggyBankStore
///
/// Properties:
/// * [name] 
/// * [accounts] 
/// * [targetAmount] 
/// * [currentAmount] 
/// * [startDate] - The date you started with this piggy bank.
/// * [targetDate] - The date you intend to finish saving money.
/// * [order] 
/// * [active] 
/// * [notes] 
/// * [objectGroupId] - The group ID of the group this object is part of. NULL if no group.
/// * [objectGroupTitle] - The name of the group. NULL if no group.
@BuiltValue()
abstract class PiggyBankStore implements Built<PiggyBankStore, PiggyBankStoreBuilder> {
  @BuiltValueField(wireName: r'name')
  String get name;

  @BuiltValueField(wireName: r'accounts')
  BuiltList<PiggyBankAccountStore>? get accounts;

  @BuiltValueField(wireName: r'target_amount')
  String? get targetAmount;

  @BuiltValueField(wireName: r'current_amount')
  String? get currentAmount;

  /// The date you started with this piggy bank.
  @BuiltValueField(wireName: r'start_date')
  Date get startDate;

  /// The date you intend to finish saving money.
  @BuiltValueField(wireName: r'target_date')
  Date? get targetDate;

  @BuiltValueField(wireName: r'order')
  int? get order;

  @BuiltValueField(wireName: r'active')
  bool? get active;

  @BuiltValueField(wireName: r'notes')
  String? get notes;

  /// The group ID of the group this object is part of. NULL if no group.
  @BuiltValueField(wireName: r'object_group_id')
  String? get objectGroupId;

  /// The name of the group. NULL if no group.
  @BuiltValueField(wireName: r'object_group_title')
  String? get objectGroupTitle;

  PiggyBankStore._();

  factory PiggyBankStore([void updates(PiggyBankStoreBuilder b)]) = _$PiggyBankStore;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(PiggyBankStoreBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<PiggyBankStore> get serializer => _$PiggyBankStoreSerializer();
}

class _$PiggyBankStoreSerializer implements PrimitiveSerializer<PiggyBankStore> {
  @override
  final Iterable<Type> types = const [PiggyBankStore, _$PiggyBankStore];

  @override
  final String wireName = r'PiggyBankStore';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    PiggyBankStore object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'name';
    yield serializers.serialize(
      object.name,
      specifiedType: const FullType(String),
    );
    if (object.accounts != null) {
      yield r'accounts';
      yield serializers.serialize(
        object.accounts,
        specifiedType: const FullType(BuiltList, [FullType(PiggyBankAccountStore)]),
      );
    }
    yield r'target_amount';
    yield object.targetAmount == null ? null : serializers.serialize(
      object.targetAmount,
      specifiedType: const FullType.nullable(String),
    );
    if (object.currentAmount != null) {
      yield r'current_amount';
      yield serializers.serialize(
        object.currentAmount,
        specifiedType: const FullType(String),
      );
    }
    yield r'start_date';
    yield serializers.serialize(
      object.startDate,
      specifiedType: const FullType(Date),
    );
    if (object.targetDate != null) {
      yield r'target_date';
      yield serializers.serialize(
        object.targetDate,
        specifiedType: const FullType.nullable(Date),
      );
    }
    if (object.order != null) {
      yield r'order';
      yield serializers.serialize(
        object.order,
        specifiedType: const FullType(int),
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
    if (object.objectGroupId != null) {
      yield r'object_group_id';
      yield serializers.serialize(
        object.objectGroupId,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.objectGroupTitle != null) {
      yield r'object_group_title';
      yield serializers.serialize(
        object.objectGroupTitle,
        specifiedType: const FullType.nullable(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    PiggyBankStore object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required PiggyBankStoreBuilder result,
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
        case r'accounts':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(PiggyBankAccountStore)]),
          ) as BuiltList<PiggyBankAccountStore>?;
          if (valueDes == null) continue;
          result.accounts.replace(valueDes);
          break;
        case r'target_amount':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.targetAmount = valueDes;
          break;
        case r'current_amount':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.currentAmount = valueDes;
          break;
        case r'start_date':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(Date),
          ) as Date;
          result.startDate = valueDes;
          break;
        case r'target_date':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(Date),
          ) as Date?;
          if (valueDes == null) continue;
          result.targetDate = valueDes;
          break;
        case r'order':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.order = valueDes;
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
        case r'object_group_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.objectGroupId = valueDes;
          break;
        case r'object_group_title':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.objectGroupTitle = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  PiggyBankStore deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = PiggyBankStoreBuilder();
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

