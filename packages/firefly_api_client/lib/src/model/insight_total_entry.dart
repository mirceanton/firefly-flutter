//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'insight_total_entry.g.dart';

/// InsightTotalEntry
///
/// Properties:
/// * [difference] - The amount spent between start date and end date, defined as a string, for this expense account and all asset accounts.
/// * [differenceFloat] - The amount spent between start date and end date, defined as a string, for this expense account and all asset accounts. This number is a float (double) and may have rounding errors.
/// * [currencyId] - The currency ID of the expenses listed for this expense account.
/// * [currencyCode] - The currency code of the expenses listed for this expense account.
@BuiltValue()
abstract class InsightTotalEntry implements Built<InsightTotalEntry, InsightTotalEntryBuilder> {
  /// The amount spent between start date and end date, defined as a string, for this expense account and all asset accounts.
  @BuiltValueField(wireName: r'difference')
  String? get difference;

  /// The amount spent between start date and end date, defined as a string, for this expense account and all asset accounts. This number is a float (double) and may have rounding errors.
  @BuiltValueField(wireName: r'difference_float')
  double? get differenceFloat;

  /// The currency ID of the expenses listed for this expense account.
  @BuiltValueField(wireName: r'currency_id')
  String? get currencyId;

  /// The currency code of the expenses listed for this expense account.
  @BuiltValueField(wireName: r'currency_code')
  String? get currencyCode;

  InsightTotalEntry._();

  factory InsightTotalEntry([void updates(InsightTotalEntryBuilder b)]) = _$InsightTotalEntry;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(InsightTotalEntryBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<InsightTotalEntry> get serializer => _$InsightTotalEntrySerializer();
}

class _$InsightTotalEntrySerializer implements PrimitiveSerializer<InsightTotalEntry> {
  @override
  final Iterable<Type> types = const [InsightTotalEntry, _$InsightTotalEntry];

  @override
  final String wireName = r'InsightTotalEntry';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    InsightTotalEntry object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.difference != null) {
      yield r'difference';
      yield serializers.serialize(
        object.difference,
        specifiedType: const FullType(String),
      );
    }
    if (object.differenceFloat != null) {
      yield r'difference_float';
      yield serializers.serialize(
        object.differenceFloat,
        specifiedType: const FullType(double),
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
  }

  @override
  Object serialize(
    Serializers serializers,
    InsightTotalEntry object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required InsightTotalEntryBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'difference':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.difference = valueDes;
          break;
        case r'difference_float':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(double),
          ) as double?;
          if (valueDes == null) continue;
          result.differenceFloat = valueDes;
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
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  InsightTotalEntry deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = InsightTotalEntryBuilder();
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

