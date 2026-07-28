//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'insight_group_entry.g.dart';

/// InsightGroupEntry
///
/// Properties:
/// * [id] - This ID is a reference to the original object.
/// * [name] - This is the name of the object.
/// * [difference] - The amount spent or earned between start date and end date, a number defined as a string, for this object and all asset accounts.
/// * [differenceFloat] - The amount spent or earned between start date and end date, a number as a float, for this object and all asset accounts. May have rounding errors.
/// * [currencyId] - The currency ID of the expenses listed for this account.
/// * [currencyCode] - The currency code of the expenses listed for this account.
@BuiltValue()
abstract class InsightGroupEntry implements Built<InsightGroupEntry, InsightGroupEntryBuilder> {
  /// This ID is a reference to the original object.
  @BuiltValueField(wireName: r'id')
  String? get id;

  /// This is the name of the object.
  @BuiltValueField(wireName: r'name')
  String? get name;

  /// The amount spent or earned between start date and end date, a number defined as a string, for this object and all asset accounts.
  @BuiltValueField(wireName: r'difference')
  String? get difference;

  /// The amount spent or earned between start date and end date, a number as a float, for this object and all asset accounts. May have rounding errors.
  @BuiltValueField(wireName: r'difference_float')
  double? get differenceFloat;

  /// The currency ID of the expenses listed for this account.
  @BuiltValueField(wireName: r'currency_id')
  String? get currencyId;

  /// The currency code of the expenses listed for this account.
  @BuiltValueField(wireName: r'currency_code')
  String? get currencyCode;

  InsightGroupEntry._();

  factory InsightGroupEntry([void updates(InsightGroupEntryBuilder b)]) = _$InsightGroupEntry;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(InsightGroupEntryBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<InsightGroupEntry> get serializer => _$InsightGroupEntrySerializer();
}

class _$InsightGroupEntrySerializer implements PrimitiveSerializer<InsightGroupEntry> {
  @override
  final Iterable<Type> types = const [InsightGroupEntry, _$InsightGroupEntry];

  @override
  final String wireName = r'InsightGroupEntry';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    InsightGroupEntry object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.id != null) {
      yield r'id';
      yield serializers.serialize(
        object.id,
        specifiedType: const FullType(String),
      );
    }
    if (object.name != null) {
      yield r'name';
      yield serializers.serialize(
        object.name,
        specifiedType: const FullType(String),
      );
    }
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
    InsightGroupEntry object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required InsightGroupEntryBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.id = valueDes;
          break;
        case r'name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.name = valueDes;
          break;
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
  InsightGroupEntry deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = InsightGroupEntryBuilder();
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

