//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:firefly_api_client/src/model/piggy_bank_account_read.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'piggy_bank_properties.g.dart';

/// PiggyBankProperties
///
/// Properties:
/// * [createdAt] 
/// * [updatedAt] 
/// * [name] 
/// * [percentage] - The percentage of the target amount that has been saved, if a target amount is set.
/// * [startDate] - The date you started with this piggy bank.
/// * [targetDate] - The date you intend to finish saving money.
/// * [order] 
/// * [active] 
/// * [notes] 
/// * [objectGroupId] - The group ID of the group this object is part of. NULL if no group.
/// * [objectGroupOrder] - The order of the group. At least 1, for the highest sorting.
/// * [objectGroupTitle] - The name of the group. NULL if no group.
/// * [accounts] 
/// * [objectHasCurrencySetting] - Indicates whether the object has a currency setting. If false, the object uses the administration's primary currency.
/// * [currencyId] - The currency ID of the currency associated with this object.
/// * [currencyName] - The currency name of the currency associated with this object.
/// * [currencyCode] - The currency code of the currency associated with this object.
/// * [currencySymbol] 
/// * [currencyDecimalPlaces] 
/// * [primaryCurrencyId] - The currency ID of the administration's primary currency.
/// * [primaryCurrencyName] - The currency name of the administration's primary currency.
/// * [primaryCurrencyCode] - The currency code of the administration's primary currency.
/// * [primaryCurrencySymbol] - The currency symbol of the administration's primary currency.
/// * [primaryCurrencyDecimalPlaces] - The currency decimal places of the administration's primary currency.
/// * [targetAmount] 
/// * [pcTargetAmount] - The target amount in the primary currency of the administration.
/// * [currentAmount] 
/// * [pcCurrentAmount] - The current amount in the primary currency of the administration.
/// * [leftToSave] 
/// * [pcLeftToSave] 
/// * [savePerMonth] 
/// * [pcSavePerMonth] 
@BuiltValue()
abstract class PiggyBankProperties implements Built<PiggyBankProperties, PiggyBankPropertiesBuilder> {
  @BuiltValueField(wireName: r'created_at')
  DateTime? get createdAt;

  @BuiltValueField(wireName: r'updated_at')
  DateTime? get updatedAt;

  @BuiltValueField(wireName: r'name')
  String get name;

  /// The percentage of the target amount that has been saved, if a target amount is set.
  @BuiltValueField(wireName: r'percentage')
  int? get percentage;

  /// The date you started with this piggy bank.
  @BuiltValueField(wireName: r'start_date')
  DateTime? get startDate;

  /// The date you intend to finish saving money.
  @BuiltValueField(wireName: r'target_date')
  DateTime? get targetDate;

  @BuiltValueField(wireName: r'order')
  int? get order;

  @BuiltValueField(wireName: r'active')
  bool? get active;

  @BuiltValueField(wireName: r'notes')
  String? get notes;

  /// The group ID of the group this object is part of. NULL if no group.
  @BuiltValueField(wireName: r'object_group_id')
  String? get objectGroupId;

  /// The order of the group. At least 1, for the highest sorting.
  @BuiltValueField(wireName: r'object_group_order')
  int? get objectGroupOrder;

  /// The name of the group. NULL if no group.
  @BuiltValueField(wireName: r'object_group_title')
  String? get objectGroupTitle;

  @BuiltValueField(wireName: r'accounts')
  BuiltList<PiggyBankAccountRead>? get accounts;

  /// Indicates whether the object has a currency setting. If false, the object uses the administration's primary currency.
  @BuiltValueField(wireName: r'object_has_currency_setting')
  bool? get objectHasCurrencySetting;

  /// The currency ID of the currency associated with this object.
  @BuiltValueField(wireName: r'currency_id')
  String? get currencyId;

  /// The currency name of the currency associated with this object.
  @BuiltValueField(wireName: r'currency_name')
  String? get currencyName;

  /// The currency code of the currency associated with this object.
  @BuiltValueField(wireName: r'currency_code')
  String? get currencyCode;

  @BuiltValueField(wireName: r'currency_symbol')
  String? get currencySymbol;

  @BuiltValueField(wireName: r'currency_decimal_places')
  int? get currencyDecimalPlaces;

  /// The currency ID of the administration's primary currency.
  @BuiltValueField(wireName: r'primary_currency_id')
  String? get primaryCurrencyId;

  /// The currency name of the administration's primary currency.
  @BuiltValueField(wireName: r'primary_currency_name')
  String? get primaryCurrencyName;

  /// The currency code of the administration's primary currency.
  @BuiltValueField(wireName: r'primary_currency_code')
  String? get primaryCurrencyCode;

  /// The currency symbol of the administration's primary currency.
  @BuiltValueField(wireName: r'primary_currency_symbol')
  String? get primaryCurrencySymbol;

  /// The currency decimal places of the administration's primary currency.
  @BuiltValueField(wireName: r'primary_currency_decimal_places')
  int? get primaryCurrencyDecimalPlaces;

  @BuiltValueField(wireName: r'target_amount')
  String? get targetAmount;

  /// The target amount in the primary currency of the administration.
  @BuiltValueField(wireName: r'pc_target_amount')
  String? get pcTargetAmount;

  @BuiltValueField(wireName: r'current_amount')
  String? get currentAmount;

  /// The current amount in the primary currency of the administration.
  @BuiltValueField(wireName: r'pc_current_amount')
  String? get pcCurrentAmount;

  @BuiltValueField(wireName: r'left_to_save')
  String? get leftToSave;

  @BuiltValueField(wireName: r'pc_left_to_save')
  String? get pcLeftToSave;

  @BuiltValueField(wireName: r'save_per_month')
  String? get savePerMonth;

  @BuiltValueField(wireName: r'pc_save_per_month')
  String? get pcSavePerMonth;

  PiggyBankProperties._();

  factory PiggyBankProperties([void updates(PiggyBankPropertiesBuilder b)]) = _$PiggyBankProperties;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(PiggyBankPropertiesBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<PiggyBankProperties> get serializer => _$PiggyBankPropertiesSerializer();
}

class _$PiggyBankPropertiesSerializer implements PrimitiveSerializer<PiggyBankProperties> {
  @override
  final Iterable<Type> types = const [PiggyBankProperties, _$PiggyBankProperties];

  @override
  final String wireName = r'PiggyBankProperties';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    PiggyBankProperties object, {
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
    yield r'name';
    yield serializers.serialize(
      object.name,
      specifiedType: const FullType(String),
    );
    if (object.percentage != null) {
      yield r'percentage';
      yield serializers.serialize(
        object.percentage,
        specifiedType: const FullType.nullable(int),
      );
    }
    if (object.startDate != null) {
      yield r'start_date';
      yield serializers.serialize(
        object.startDate,
        specifiedType: const FullType(DateTime),
      );
    }
    if (object.targetDate != null) {
      yield r'target_date';
      yield serializers.serialize(
        object.targetDate,
        specifiedType: const FullType.nullable(DateTime),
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
    if (object.objectGroupOrder != null) {
      yield r'object_group_order';
      yield serializers.serialize(
        object.objectGroupOrder,
        specifiedType: const FullType.nullable(int),
      );
    }
    if (object.objectGroupTitle != null) {
      yield r'object_group_title';
      yield serializers.serialize(
        object.objectGroupTitle,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.accounts != null) {
      yield r'accounts';
      yield serializers.serialize(
        object.accounts,
        specifiedType: const FullType(BuiltList, [FullType(PiggyBankAccountRead)]),
      );
    }
    if (object.objectHasCurrencySetting != null) {
      yield r'object_has_currency_setting';
      yield serializers.serialize(
        object.objectHasCurrencySetting,
        specifiedType: const FullType(bool),
      );
    }
    if (object.currencyId != null) {
      yield r'currency_id';
      yield serializers.serialize(
        object.currencyId,
        specifiedType: const FullType(String),
      );
    }
    if (object.currencyName != null) {
      yield r'currency_name';
      yield serializers.serialize(
        object.currencyName,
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
    if (object.currencySymbol != null) {
      yield r'currency_symbol';
      yield serializers.serialize(
        object.currencySymbol,
        specifiedType: const FullType(String),
      );
    }
    if (object.currencyDecimalPlaces != null) {
      yield r'currency_decimal_places';
      yield serializers.serialize(
        object.currencyDecimalPlaces,
        specifiedType: const FullType(int),
      );
    }
    if (object.primaryCurrencyId != null) {
      yield r'primary_currency_id';
      yield serializers.serialize(
        object.primaryCurrencyId,
        specifiedType: const FullType(String),
      );
    }
    if (object.primaryCurrencyName != null) {
      yield r'primary_currency_name';
      yield serializers.serialize(
        object.primaryCurrencyName,
        specifiedType: const FullType(String),
      );
    }
    if (object.primaryCurrencyCode != null) {
      yield r'primary_currency_code';
      yield serializers.serialize(
        object.primaryCurrencyCode,
        specifiedType: const FullType(String),
      );
    }
    if (object.primaryCurrencySymbol != null) {
      yield r'primary_currency_symbol';
      yield serializers.serialize(
        object.primaryCurrencySymbol,
        specifiedType: const FullType(String),
      );
    }
    if (object.primaryCurrencyDecimalPlaces != null) {
      yield r'primary_currency_decimal_places';
      yield serializers.serialize(
        object.primaryCurrencyDecimalPlaces,
        specifiedType: const FullType(int),
      );
    }
    yield r'target_amount';
    yield object.targetAmount == null ? null : serializers.serialize(
      object.targetAmount,
      specifiedType: const FullType.nullable(String),
    );
    if (object.pcTargetAmount != null) {
      yield r'pc_target_amount';
      yield serializers.serialize(
        object.pcTargetAmount,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.currentAmount != null) {
      yield r'current_amount';
      yield serializers.serialize(
        object.currentAmount,
        specifiedType: const FullType(String),
      );
    }
    if (object.pcCurrentAmount != null) {
      yield r'pc_current_amount';
      yield serializers.serialize(
        object.pcCurrentAmount,
        specifiedType: const FullType(String),
      );
    }
    if (object.leftToSave != null) {
      yield r'left_to_save';
      yield serializers.serialize(
        object.leftToSave,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.pcLeftToSave != null) {
      yield r'pc_left_to_save';
      yield serializers.serialize(
        object.pcLeftToSave,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.savePerMonth != null) {
      yield r'save_per_month';
      yield serializers.serialize(
        object.savePerMonth,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.pcSavePerMonth != null) {
      yield r'pc_save_per_month';
      yield serializers.serialize(
        object.pcSavePerMonth,
        specifiedType: const FullType.nullable(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    PiggyBankProperties object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required PiggyBankPropertiesBuilder result,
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
        case r'name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.name = valueDes;
          break;
        case r'percentage':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.percentage = valueDes;
          break;
        case r'start_date':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DateTime),
          ) as DateTime?;
          if (valueDes == null) continue;
          result.startDate = valueDes;
          break;
        case r'target_date':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DateTime),
          ) as DateTime?;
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
        case r'object_group_order':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.objectGroupOrder = valueDes;
          break;
        case r'object_group_title':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.objectGroupTitle = valueDes;
          break;
        case r'accounts':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(PiggyBankAccountRead)]),
          ) as BuiltList<PiggyBankAccountRead>?;
          if (valueDes == null) continue;
          result.accounts.replace(valueDes);
          break;
        case r'object_has_currency_setting':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.objectHasCurrencySetting = valueDes;
          break;
        case r'currency_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.currencyId = valueDes;
          break;
        case r'currency_name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.currencyName = valueDes;
          break;
        case r'currency_code':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.currencyCode = valueDes;
          break;
        case r'currency_symbol':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.currencySymbol = valueDes;
          break;
        case r'currency_decimal_places':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.currencyDecimalPlaces = valueDes;
          break;
        case r'primary_currency_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.primaryCurrencyId = valueDes;
          break;
        case r'primary_currency_name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.primaryCurrencyName = valueDes;
          break;
        case r'primary_currency_code':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.primaryCurrencyCode = valueDes;
          break;
        case r'primary_currency_symbol':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.primaryCurrencySymbol = valueDes;
          break;
        case r'primary_currency_decimal_places':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.primaryCurrencyDecimalPlaces = valueDes;
          break;
        case r'target_amount':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.targetAmount = valueDes;
          break;
        case r'pc_target_amount':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.pcTargetAmount = valueDes;
          break;
        case r'current_amount':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.currentAmount = valueDes;
          break;
        case r'pc_current_amount':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.pcCurrentAmount = valueDes;
          break;
        case r'left_to_save':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.leftToSave = valueDes;
          break;
        case r'pc_left_to_save':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.pcLeftToSave = valueDes;
          break;
        case r'save_per_month':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.savePerMonth = valueDes;
          break;
        case r'pc_save_per_month':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.pcSavePerMonth = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  PiggyBankProperties deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = PiggyBankPropertiesBuilder();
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

