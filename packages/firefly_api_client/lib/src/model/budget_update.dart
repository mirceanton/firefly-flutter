//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:firefly_api_client/src/model/auto_budget_period.dart';
import 'package:firefly_api_client/src/model/auto_budget_type.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'budget_update.g.dart';

/// BudgetUpdate
///
/// Properties:
/// * [name] 
/// * [active] 
/// * [order] 
/// * [notes] 
/// * [fireWebhooks] - Whether or not to fire the webhooks that are related to this event.
/// * [autoBudgetType] 
/// * [autoBudgetCurrencyId] - Use either currency_id or currency_code. Defaults to the user's financial administration's currency.
/// * [autoBudgetCurrencyCode] - Use either currency_id or currency_code. Defaults to the user's financial administration's currency.
/// * [autoBudgetAmount] 
/// * [autoBudgetPeriod] 
@BuiltValue()
abstract class BudgetUpdate implements Built<BudgetUpdate, BudgetUpdateBuilder> {
  @BuiltValueField(wireName: r'name')
  String get name;

  @BuiltValueField(wireName: r'active')
  bool? get active;

  @BuiltValueField(wireName: r'order')
  int? get order;

  @BuiltValueField(wireName: r'notes')
  String? get notes;

  /// Whether or not to fire the webhooks that are related to this event.
  @BuiltValueField(wireName: r'fire_webhooks')
  bool? get fireWebhooks;

  @BuiltValueField(wireName: r'auto_budget_type')
  AutoBudgetType? get autoBudgetType;
  // enum autoBudgetTypeEnum {  reset,  rollover,  none,  ,  };

  /// Use either currency_id or currency_code. Defaults to the user's financial administration's currency.
  @BuiltValueField(wireName: r'auto_budget_currency_id')
  String? get autoBudgetCurrencyId;

  /// Use either currency_id or currency_code. Defaults to the user's financial administration's currency.
  @BuiltValueField(wireName: r'auto_budget_currency_code')
  String? get autoBudgetCurrencyCode;

  @BuiltValueField(wireName: r'auto_budget_amount')
  String? get autoBudgetAmount;

  @BuiltValueField(wireName: r'auto_budget_period')
  AutoBudgetPeriod? get autoBudgetPeriod;
  // enum autoBudgetPeriodEnum {  daily,  weekly,  monthly,  quarterly,  half-year,  yearly,  ,  };

  BudgetUpdate._();

  factory BudgetUpdate([void updates(BudgetUpdateBuilder b)]) = _$BudgetUpdate;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(BudgetUpdateBuilder b) => b
      ..fireWebhooks = true;

  @BuiltValueSerializer(custom: true)
  static Serializer<BudgetUpdate> get serializer => _$BudgetUpdateSerializer();
}

class _$BudgetUpdateSerializer implements PrimitiveSerializer<BudgetUpdate> {
  @override
  final Iterable<Type> types = const [BudgetUpdate, _$BudgetUpdate];

  @override
  final String wireName = r'BudgetUpdate';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    BudgetUpdate object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'name';
    yield serializers.serialize(
      object.name,
      specifiedType: const FullType(String),
    );
    if (object.active != null) {
      yield r'active';
      yield serializers.serialize(
        object.active,
        specifiedType: const FullType(bool),
      );
    }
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
    if (object.fireWebhooks != null) {
      yield r'fire_webhooks';
      yield serializers.serialize(
        object.fireWebhooks,
        specifiedType: const FullType(bool),
      );
    }
    if (object.autoBudgetType != null) {
      yield r'auto_budget_type';
      yield serializers.serialize(
        object.autoBudgetType,
        specifiedType: const FullType.nullable(AutoBudgetType),
      );
    }
    if (object.autoBudgetCurrencyId != null) {
      yield r'auto_budget_currency_id';
      yield serializers.serialize(
        object.autoBudgetCurrencyId,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.autoBudgetCurrencyCode != null) {
      yield r'auto_budget_currency_code';
      yield serializers.serialize(
        object.autoBudgetCurrencyCode,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.autoBudgetAmount != null) {
      yield r'auto_budget_amount';
      yield serializers.serialize(
        object.autoBudgetAmount,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.autoBudgetPeriod != null) {
      yield r'auto_budget_period';
      yield serializers.serialize(
        object.autoBudgetPeriod,
        specifiedType: const FullType.nullable(AutoBudgetPeriod),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    BudgetUpdate object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required BudgetUpdateBuilder result,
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
        case r'active':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.active = valueDes;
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
        case r'fire_webhooks':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.fireWebhooks = valueDes;
          break;
        case r'auto_budget_type':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(AutoBudgetType),
          ) as AutoBudgetType?;
          if (valueDes == null) continue;
          result.autoBudgetType = valueDes;
          break;
        case r'auto_budget_currency_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.autoBudgetCurrencyId = valueDes;
          break;
        case r'auto_budget_currency_code':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.autoBudgetCurrencyCode = valueDes;
          break;
        case r'auto_budget_amount':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.autoBudgetAmount = valueDes;
          break;
        case r'auto_budget_period':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(AutoBudgetPeriod),
          ) as AutoBudgetPeriod?;
          if (valueDes == null) continue;
          result.autoBudgetPeriod = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  BudgetUpdate deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = BudgetUpdateBuilder();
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

