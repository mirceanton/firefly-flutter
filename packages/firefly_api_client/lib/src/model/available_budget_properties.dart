//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:firefly_api_client/src/model/array_entry_with_currency_and_sum.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'available_budget_properties.g.dart';

/// AvailableBudgetProperties
///
/// Properties:
/// * [createdAt] 
/// * [updatedAt] 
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
/// * [amount] - The amount of this available budget in the currency of this available budget.
/// * [pcAmount] - The amount of this available budget in the primary currency (pc) of this administration.
/// * [start] - Start date of the available budget.
/// * [end] - End date of the available budget.
/// * [spentInBudgets] 
/// * [pcSpentInBudgets] - The amount spent in budgets in the primary currency (pc) of this administration. 
/// * [spentOutsideBudgets] 
/// * [pcSpentOutsideBudgets] - The amount spent outside of budgets in the primary currency (pc) of this administration. 
@BuiltValue()
abstract class AvailableBudgetProperties implements Built<AvailableBudgetProperties, AvailableBudgetPropertiesBuilder> {
  @BuiltValueField(wireName: r'created_at')
  DateTime? get createdAt;

  @BuiltValueField(wireName: r'updated_at')
  DateTime? get updatedAt;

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

  /// The amount of this available budget in the currency of this available budget.
  @BuiltValueField(wireName: r'amount')
  String? get amount;

  /// The amount of this available budget in the primary currency (pc) of this administration.
  @BuiltValueField(wireName: r'pc_amount')
  String? get pcAmount;

  /// Start date of the available budget.
  @BuiltValueField(wireName: r'start')
  DateTime? get start;

  /// End date of the available budget.
  @BuiltValueField(wireName: r'end')
  DateTime? get end;

  @BuiltValueField(wireName: r'spent_in_budgets')
  BuiltList<ArrayEntryWithCurrencyAndSum>? get spentInBudgets;

  /// The amount spent in budgets in the primary currency (pc) of this administration. 
  @BuiltValueField(wireName: r'pc_spent_in_budgets')
  BuiltList<ArrayEntryWithCurrencyAndSum>? get pcSpentInBudgets;

  @BuiltValueField(wireName: r'spent_outside_budgets')
  BuiltList<ArrayEntryWithCurrencyAndSum>? get spentOutsideBudgets;

  /// The amount spent outside of budgets in the primary currency (pc) of this administration. 
  @BuiltValueField(wireName: r'pc_spent_outside_budgets')
  BuiltList<ArrayEntryWithCurrencyAndSum>? get pcSpentOutsideBudgets;

  AvailableBudgetProperties._();

  factory AvailableBudgetProperties([void updates(AvailableBudgetPropertiesBuilder b)]) = _$AvailableBudgetProperties;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(AvailableBudgetPropertiesBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<AvailableBudgetProperties> get serializer => _$AvailableBudgetPropertiesSerializer();
}

class _$AvailableBudgetPropertiesSerializer implements PrimitiveSerializer<AvailableBudgetProperties> {
  @override
  final Iterable<Type> types = const [AvailableBudgetProperties, _$AvailableBudgetProperties];

  @override
  final String wireName = r'AvailableBudgetProperties';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    AvailableBudgetProperties object, {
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
    if (object.amount != null) {
      yield r'amount';
      yield serializers.serialize(
        object.amount,
        specifiedType: const FullType(String),
      );
    }
    if (object.pcAmount != null) {
      yield r'pc_amount';
      yield serializers.serialize(
        object.pcAmount,
        specifiedType: const FullType(String),
      );
    }
    if (object.start != null) {
      yield r'start';
      yield serializers.serialize(
        object.start,
        specifiedType: const FullType(DateTime),
      );
    }
    if (object.end != null) {
      yield r'end';
      yield serializers.serialize(
        object.end,
        specifiedType: const FullType(DateTime),
      );
    }
    if (object.spentInBudgets != null) {
      yield r'spent_in_budgets';
      yield serializers.serialize(
        object.spentInBudgets,
        specifiedType: const FullType(BuiltList, [FullType(ArrayEntryWithCurrencyAndSum)]),
      );
    }
    if (object.pcSpentInBudgets != null) {
      yield r'pc_spent_in_budgets';
      yield serializers.serialize(
        object.pcSpentInBudgets,
        specifiedType: const FullType(BuiltList, [FullType(ArrayEntryWithCurrencyAndSum)]),
      );
    }
    if (object.spentOutsideBudgets != null) {
      yield r'spent_outside_budgets';
      yield serializers.serialize(
        object.spentOutsideBudgets,
        specifiedType: const FullType(BuiltList, [FullType(ArrayEntryWithCurrencyAndSum)]),
      );
    }
    if (object.pcSpentOutsideBudgets != null) {
      yield r'pc_spent_outside_budgets';
      yield serializers.serialize(
        object.pcSpentOutsideBudgets,
        specifiedType: const FullType(BuiltList, [FullType(ArrayEntryWithCurrencyAndSum)]),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    AvailableBudgetProperties object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required AvailableBudgetPropertiesBuilder result,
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
        case r'amount':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.amount = valueDes;
          break;
        case r'pc_amount':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.pcAmount = valueDes;
          break;
        case r'start':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DateTime),
          ) as DateTime?;
          if (valueDes == null) continue;
          result.start = valueDes;
          break;
        case r'end':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DateTime),
          ) as DateTime?;
          if (valueDes == null) continue;
          result.end = valueDes;
          break;
        case r'spent_in_budgets':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(ArrayEntryWithCurrencyAndSum)]),
          ) as BuiltList<ArrayEntryWithCurrencyAndSum>?;
          if (valueDes == null) continue;
          result.spentInBudgets.replace(valueDes);
          break;
        case r'pc_spent_in_budgets':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(ArrayEntryWithCurrencyAndSum)]),
          ) as BuiltList<ArrayEntryWithCurrencyAndSum>?;
          if (valueDes == null) continue;
          result.pcSpentInBudgets.replace(valueDes);
          break;
        case r'spent_outside_budgets':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(ArrayEntryWithCurrencyAndSum)]),
          ) as BuiltList<ArrayEntryWithCurrencyAndSum>?;
          if (valueDes == null) continue;
          result.spentOutsideBudgets.replace(valueDes);
          break;
        case r'pc_spent_outside_budgets':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(ArrayEntryWithCurrencyAndSum)]),
          ) as BuiltList<ArrayEntryWithCurrencyAndSum>?;
          if (valueDes == null) continue;
          result.pcSpentOutsideBudgets.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  AvailableBudgetProperties deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = AvailableBudgetPropertiesBuilder();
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

