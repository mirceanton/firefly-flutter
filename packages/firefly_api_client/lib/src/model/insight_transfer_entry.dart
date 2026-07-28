//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'insight_transfer_entry.g.dart';

/// InsightTransferEntry
///
/// Properties:
/// * [id] - This ID is a reference to the original object.
/// * [name] - This is the name of the object.
/// * [difference] - The total amount transferred between start date and end date, a number defined as a string, for this asset account.
/// * [differenceFloat] - The total amount transferred between start date and end date, a number as a float, for this asset account. May have rounding errors.
/// * [in_] - The total amount transferred TO this account between start date and end date, a number defined as a string, for this asset account.
/// * [inFloat] - The total amount transferred FROM this account between start date and end date, a number as a float, for this asset account. May have rounding errors.
/// * [out_] - The total amount transferred FROM this account between start date and end date, a number defined as a string, for this asset account.
/// * [outFloat] - The total amount transferred TO this account between start date and end date, a number as a float, for this asset account. May have rounding errors.
/// * [currencyId] - The currency ID of the expenses listed for this account.
/// * [currencyCode] - The currency code of the expenses listed for this account.
@BuiltValue()
abstract class InsightTransferEntry implements Built<InsightTransferEntry, InsightTransferEntryBuilder> {
  /// This ID is a reference to the original object.
  @BuiltValueField(wireName: r'id')
  String? get id;

  /// This is the name of the object.
  @BuiltValueField(wireName: r'name')
  String? get name;

  /// The total amount transferred between start date and end date, a number defined as a string, for this asset account.
  @BuiltValueField(wireName: r'difference')
  String? get difference;

  /// The total amount transferred between start date and end date, a number as a float, for this asset account. May have rounding errors.
  @BuiltValueField(wireName: r'difference_float')
  double? get differenceFloat;

  /// The total amount transferred TO this account between start date and end date, a number defined as a string, for this asset account.
  @BuiltValueField(wireName: r'in')
  String? get in_;

  /// The total amount transferred FROM this account between start date and end date, a number as a float, for this asset account. May have rounding errors.
  @BuiltValueField(wireName: r'in_float')
  double? get inFloat;

  /// The total amount transferred FROM this account between start date and end date, a number defined as a string, for this asset account.
  @BuiltValueField(wireName: r'out')
  String? get out_;

  /// The total amount transferred TO this account between start date and end date, a number as a float, for this asset account. May have rounding errors.
  @BuiltValueField(wireName: r'out_float')
  double? get outFloat;

  /// The currency ID of the expenses listed for this account.
  @BuiltValueField(wireName: r'currency_id')
  String? get currencyId;

  /// The currency code of the expenses listed for this account.
  @BuiltValueField(wireName: r'currency_code')
  String? get currencyCode;

  InsightTransferEntry._();

  factory InsightTransferEntry([void updates(InsightTransferEntryBuilder b)]) = _$InsightTransferEntry;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(InsightTransferEntryBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<InsightTransferEntry> get serializer => _$InsightTransferEntrySerializer();
}

class _$InsightTransferEntrySerializer implements PrimitiveSerializer<InsightTransferEntry> {
  @override
  final Iterable<Type> types = const [InsightTransferEntry, _$InsightTransferEntry];

  @override
  final String wireName = r'InsightTransferEntry';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    InsightTransferEntry object, {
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
    if (object.in_ != null) {
      yield r'in';
      yield serializers.serialize(
        object.in_,
        specifiedType: const FullType(String),
      );
    }
    if (object.inFloat != null) {
      yield r'in_float';
      yield serializers.serialize(
        object.inFloat,
        specifiedType: const FullType(double),
      );
    }
    if (object.out_ != null) {
      yield r'out';
      yield serializers.serialize(
        object.out_,
        specifiedType: const FullType(String),
      );
    }
    if (object.outFloat != null) {
      yield r'out_float';
      yield serializers.serialize(
        object.outFloat,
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
    InsightTransferEntry object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required InsightTransferEntryBuilder result,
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
        case r'in':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.in_ = valueDes;
          break;
        case r'in_float':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(double),
          ) as double?;
          if (valueDes == null) continue;
          result.inFloat = valueDes;
          break;
        case r'out':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.out_ = valueDes;
          break;
        case r'out_float':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(double),
          ) as double?;
          if (valueDes == null) continue;
          result.outFloat = valueDes;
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
  InsightTransferEntry deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = InsightTransferEntryBuilder();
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

