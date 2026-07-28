//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:firefly_api_client/src/model/array_entry_with_currency_and_sum.dart';
import 'package:firefly_api_client/src/model/auto_budget_period.dart';
import 'package:firefly_api_client/src/model/auto_budget_type.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'budget_properties.g.dart';

/// BudgetProperties
///
/// Properties:
/// * [createdAt] 
/// * [updatedAt] 
/// * [active] 
/// * [name] 
/// * [order] 
/// * [notes] 
/// * [autoBudgetType] 
/// * [autoBudgetPeriod] 
/// * [objectGroupId] - The group ID of the group this object is part of. NULL if no group.
/// * [objectGroupOrder] - The order of the group. At least 1, for the highest sorting.
/// * [objectGroupTitle] - The name of the group. NULL if no group.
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
/// * [autoBudgetAmount] - The amount for the auto-budget, if set.
/// * [pcAutoBudgetAmount] - The amount for the auto-budget, if set in the primary currency of the administration.
/// * [spent] - Information on how much was spent in this budget. Is only filled in when the start and end date are submitted.
/// * [pcSpent] - Information on how much was spent in this budget. Is only filled in when the start and end date are submitted. It is converted to the primary currency of the administration.
@BuiltValue()
abstract class BudgetProperties implements Built<BudgetProperties, BudgetPropertiesBuilder> {
  @BuiltValueField(wireName: r'created_at')
  DateTime? get createdAt;

  @BuiltValueField(wireName: r'updated_at')
  DateTime? get updatedAt;

  @BuiltValueField(wireName: r'active')
  bool? get active;

  @BuiltValueField(wireName: r'name')
  String get name;

  @BuiltValueField(wireName: r'order')
  int? get order;

  @BuiltValueField(wireName: r'notes')
  String? get notes;

  @BuiltValueField(wireName: r'auto_budget_type')
  AutoBudgetType? get autoBudgetType;
  // enum autoBudgetTypeEnum {  reset,  rollover,  none,  ,  };

  @BuiltValueField(wireName: r'auto_budget_period')
  AutoBudgetPeriod? get autoBudgetPeriod;
  // enum autoBudgetPeriodEnum {  daily,  weekly,  monthly,  quarterly,  half-year,  yearly,  ,  };

  /// The group ID of the group this object is part of. NULL if no group.
  @BuiltValueField(wireName: r'object_group_id')
  String? get objectGroupId;

  /// The order of the group. At least 1, for the highest sorting.
  @BuiltValueField(wireName: r'object_group_order')
  int? get objectGroupOrder;

  /// The name of the group. NULL if no group.
  @BuiltValueField(wireName: r'object_group_title')
  String? get objectGroupTitle;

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

  /// The amount for the auto-budget, if set.
  @BuiltValueField(wireName: r'auto_budget_amount')
  String? get autoBudgetAmount;

  /// The amount for the auto-budget, if set in the primary currency of the administration.
  @BuiltValueField(wireName: r'pc_auto_budget_amount')
  String? get pcAutoBudgetAmount;

  /// Information on how much was spent in this budget. Is only filled in when the start and end date are submitted.
  @BuiltValueField(wireName: r'spent')
  BuiltList<ArrayEntryWithCurrencyAndSum>? get spent;

  /// Information on how much was spent in this budget. Is only filled in when the start and end date are submitted. It is converted to the primary currency of the administration.
  @BuiltValueField(wireName: r'pc_spent')
  BuiltList<ArrayEntryWithCurrencyAndSum>? get pcSpent;

  BudgetProperties._();

  factory BudgetProperties([void updates(BudgetPropertiesBuilder b)]) = _$BudgetProperties;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(BudgetPropertiesBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<BudgetProperties> get serializer => _$BudgetPropertiesSerializer();
}

class _$BudgetPropertiesSerializer implements PrimitiveSerializer<BudgetProperties> {
  @override
  final Iterable<Type> types = const [BudgetProperties, _$BudgetProperties];

  @override
  final String wireName = r'BudgetProperties';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    BudgetProperties object, {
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
    if (object.active != null) {
      yield r'active';
      yield serializers.serialize(
        object.active,
        specifiedType: const FullType(bool),
      );
    }
    yield r'name';
    yield serializers.serialize(
      object.name,
      specifiedType: const FullType(String),
    );
    if (object.order != null) {
      yield r'order';
      yield serializers.serialize(
        object.order,
        specifiedType: const FullType(int),
      );
    }
    if (object.notes != null) {
      yield r'notes';
      yield serializers.serialize(
        object.notes,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.autoBudgetType != null) {
      yield r'auto_budget_type';
      yield serializers.serialize(
        object.autoBudgetType,
        specifiedType: const FullType.nullable(AutoBudgetType),
      );
    }
    if (object.autoBudgetPeriod != null) {
      yield r'auto_budget_period';
      yield serializers.serialize(
        object.autoBudgetPeriod,
        specifiedType: const FullType.nullable(AutoBudgetPeriod),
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
    if (object.autoBudgetAmount != null) {
      yield r'auto_budget_amount';
      yield serializers.serialize(
        object.autoBudgetAmount,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.pcAutoBudgetAmount != null) {
      yield r'pc_auto_budget_amount';
      yield serializers.serialize(
        object.pcAutoBudgetAmount,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.spent != null) {
      yield r'spent';
      yield serializers.serialize(
        object.spent,
        specifiedType: const FullType(BuiltList, [FullType(ArrayEntryWithCurrencyAndSum)]),
      );
    }
    if (object.pcSpent != null) {
      yield r'pc_spent';
      yield serializers.serialize(
        object.pcSpent,
        specifiedType: const FullType(BuiltList, [FullType(ArrayEntryWithCurrencyAndSum)]),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    BudgetProperties object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required BudgetPropertiesBuilder result,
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
        case r'active':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.active = valueDes;
          break;
        case r'name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.name = valueDes;
          break;
        case r'order':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.order = valueDes;
          break;
        case r'notes':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.notes = valueDes;
          break;
        case r'auto_budget_type':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(AutoBudgetType),
          ) as AutoBudgetType?;
          if (valueDes == null) continue;
          result.autoBudgetType = valueDes;
          break;
        case r'auto_budget_period':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(AutoBudgetPeriod),
          ) as AutoBudgetPeriod?;
          if (valueDes == null) continue;
          result.autoBudgetPeriod = valueDes;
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
        case r'auto_budget_amount':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.autoBudgetAmount = valueDes;
          break;
        case r'pc_auto_budget_amount':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.pcAutoBudgetAmount = valueDes;
          break;
        case r'spent':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(ArrayEntryWithCurrencyAndSum)]),
          ) as BuiltList<ArrayEntryWithCurrencyAndSum>?;
          if (valueDes == null) continue;
          result.spent.replace(valueDes);
          break;
        case r'pc_spent':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(ArrayEntryWithCurrencyAndSum)]),
          ) as BuiltList<ArrayEntryWithCurrencyAndSum>?;
          if (valueDes == null) continue;
          result.pcSpent.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  BudgetProperties deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = BudgetPropertiesBuilder();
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

