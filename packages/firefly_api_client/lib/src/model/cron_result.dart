//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:firefly_api_client/src/model/cron_result_row.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'cron_result.g.dart';

/// CronResult
///
/// Properties:
/// * [recurringTransactions] 
/// * [autoBudgets] 
/// * [telemetry] 
@BuiltValue()
abstract class CronResult implements Built<CronResult, CronResultBuilder> {
  @BuiltValueField(wireName: r'recurring_transactions')
  CronResultRow? get recurringTransactions;

  @BuiltValueField(wireName: r'auto_budgets')
  CronResultRow? get autoBudgets;

  @BuiltValueField(wireName: r'telemetry')
  CronResultRow? get telemetry;

  CronResult._();

  factory CronResult([void updates(CronResultBuilder b)]) = _$CronResult;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(CronResultBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<CronResult> get serializer => _$CronResultSerializer();
}

class _$CronResultSerializer implements PrimitiveSerializer<CronResult> {
  @override
  final Iterable<Type> types = const [CronResult, _$CronResult];

  @override
  final String wireName = r'CronResult';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    CronResult object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.recurringTransactions != null) {
      yield r'recurring_transactions';
      yield serializers.serialize(
        object.recurringTransactions,
        specifiedType: const FullType(CronResultRow),
      );
    }
    if (object.autoBudgets != null) {
      yield r'auto_budgets';
      yield serializers.serialize(
        object.autoBudgets,
        specifiedType: const FullType(CronResultRow),
      );
    }
    if (object.telemetry != null) {
      yield r'telemetry';
      yield serializers.serialize(
        object.telemetry,
        specifiedType: const FullType(CronResultRow),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    CronResult object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required CronResultBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'recurring_transactions':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(CronResultRow),
          ) as CronResultRow?;
          if (valueDes == null) continue;
          result.recurringTransactions.replace(valueDes);
          break;
        case r'auto_budgets':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(CronResultRow),
          ) as CronResultRow?;
          if (valueDes == null) continue;
          result.autoBudgets.replace(valueDes);
          break;
        case r'telemetry':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(CronResultRow),
          ) as CronResultRow?;
          if (valueDes == null) continue;
          result.telemetry.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  CronResult deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = CronResultBuilder();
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

