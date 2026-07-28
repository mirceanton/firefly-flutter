//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:firefly_api_client/src/model/date.dart';
import 'package:firefly_api_client/src/model/piggy_bank_account_update.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'piggy_bank_update.g.dart';

/// PiggyBankUpdate
///
/// Properties:
/// * [name] 
/// * [accounts] 
/// * [currencyId] 
/// * [currencyCode] 
/// * [targetAmount] 
/// * [startDate] - The date you started with this piggy bank.
/// * [targetDate] - The date you intend to finish saving money.
/// * [order] 
/// * [active] 
/// * [notes] 
/// * [objectGroupId] - The group ID of the group this object is part of. NULL if no group.
/// * [objectGroupTitle] - The name of the group. NULL if no group.
@BuiltValue()
abstract class PiggyBankUpdate implements Built<PiggyBankUpdate, PiggyBankUpdateBuilder> {
  @BuiltValueField(wireName: r'name')
  String? get name;

  @BuiltValueField(wireName: r'accounts')
  BuiltList<PiggyBankAccountUpdate>? get accounts;

  @BuiltValueField(wireName: r'currency_id')
  String? get currencyId;

  @BuiltValueField(wireName: r'currency_code')
  String? get currencyCode;

  @BuiltValueField(wireName: r'target_amount')
  String? get targetAmount;

  /// The date you started with this piggy bank.
  @BuiltValueField(wireName: r'start_date')
  Date? get startDate;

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

  PiggyBankUpdate._();

  factory PiggyBankUpdate([void updates(PiggyBankUpdateBuilder b)]) = _$PiggyBankUpdate;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(PiggyBankUpdateBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<PiggyBankUpdate> get serializer => _$PiggyBankUpdateSerializer();
}

class _$PiggyBankUpdateSerializer implements PrimitiveSerializer<PiggyBankUpdate> {
  @override
  final Iterable<Type> types = const [PiggyBankUpdate, _$PiggyBankUpdate];

  @override
  final String wireName = r'PiggyBankUpdate';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    PiggyBankUpdate object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.name != null) {
      yield r'name';
      yield serializers.serialize(
        object.name,
        specifiedType: const FullType(String),
      );
    }
    if (object.accounts != null) {
      yield r'accounts';
      yield serializers.serialize(
        object.accounts,
        specifiedType: const FullType(BuiltList, [FullType(PiggyBankAccountUpdate)]),
      );
    }
    if (object.currencyId != null) {
      yield r'currency_id';
      yield serializers.serialize(
        object.currencyId,
        specifiedType: const FullType(String),
      );
    }
    if (object.currencyCode != null) {
      yield r'currency_code';
      yield serializers.serialize(
        object.currencyCode,
        specifiedType: const FullType(String),
      );
    }
    if (object.targetAmount != null) {
      yield r'target_amount';
      yield serializers.serialize(
        object.targetAmount,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.startDate != null) {
      yield r'start_date';
      yield serializers.serialize(
        object.startDate,
        specifiedType: const FullType(Date),
      );
    }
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
    PiggyBankUpdate object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required PiggyBankUpdateBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.name = valueDes;
          break;
        case r'accounts':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(PiggyBankAccountUpdate)]),
          ) as BuiltList<PiggyBankAccountUpdate>?;
          if (valueDes == null) continue;
          result.accounts.replace(valueDes);
          break;
        case r'currency_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.currencyId = valueDes;
          break;
        case r'currency_code':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.currencyCode = valueDes;
          break;
        case r'target_amount':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.targetAmount = valueDes;
          break;
        case r'start_date':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(Date),
          ) as Date?;
          if (valueDes == null) continue;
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
  PiggyBankUpdate deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = PiggyBankUpdateBuilder();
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

