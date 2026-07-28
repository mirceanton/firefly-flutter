//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:firefly_api_client/src/model/bill_repeat_frequency.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'bill_update.g.dart';

/// BillUpdate
///
/// Properties:
/// * [currencyId] - Use either currency_id or currency_code
/// * [currencyCode] - Use either currency_id or currency_code
/// * [name] 
/// * [amountMin] 
/// * [amountMax] 
/// * [date] 
/// * [endDate] - The date after which this bill is no longer valid or applicable
/// * [extensionDate] - The date before which the bill must be renewed (or cancelled)
/// * [repeatFreq] 
/// * [skip] - How often the bill must be skipped. 1 means a bi-monthly bill.
/// * [active] - If the bill is active.
/// * [notes] 
/// * [objectGroupId] - The group ID of the group this object is part of. NULL if no group.
/// * [objectGroupTitle] - The name of the group. NULL if no group.
@BuiltValue()
abstract class BillUpdate implements Built<BillUpdate, BillUpdateBuilder> {
  /// Use either currency_id or currency_code
  @BuiltValueField(wireName: r'currency_id')
  String? get currencyId;

  /// Use either currency_id or currency_code
  @BuiltValueField(wireName: r'currency_code')
  String? get currencyCode;

  @BuiltValueField(wireName: r'name')
  String get name;

  @BuiltValueField(wireName: r'amount_min')
  String? get amountMin;

  @BuiltValueField(wireName: r'amount_max')
  String? get amountMax;

  @BuiltValueField(wireName: r'date')
  DateTime? get date;

  /// The date after which this bill is no longer valid or applicable
  @BuiltValueField(wireName: r'end_date')
  DateTime? get endDate;

  /// The date before which the bill must be renewed (or cancelled)
  @BuiltValueField(wireName: r'extension_date')
  DateTime? get extensionDate;

  @BuiltValueField(wireName: r'repeat_freq')
  BillRepeatFrequency? get repeatFreq;
  // enum repeatFreqEnum {  weekly,  monthly,  quarterly,  half-year,  yearly,  };

  /// How often the bill must be skipped. 1 means a bi-monthly bill.
  @BuiltValueField(wireName: r'skip')
  int? get skip;

  /// If the bill is active.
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

  BillUpdate._();

  factory BillUpdate([void updates(BillUpdateBuilder b)]) = _$BillUpdate;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(BillUpdateBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<BillUpdate> get serializer => _$BillUpdateSerializer();
}

class _$BillUpdateSerializer implements PrimitiveSerializer<BillUpdate> {
  @override
  final Iterable<Type> types = const [BillUpdate, _$BillUpdate];

  @override
  final String wireName = r'BillUpdate';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    BillUpdate object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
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
    yield r'name';
    yield serializers.serialize(
      object.name,
      specifiedType: const FullType(String),
    );
    if (object.amountMin != null) {
      yield r'amount_min';
      yield serializers.serialize(
        object.amountMin,
        specifiedType: const FullType(String),
      );
    }
    if (object.amountMax != null) {
      yield r'amount_max';
      yield serializers.serialize(
        object.amountMax,
        specifiedType: const FullType(String),
      );
    }
    if (object.date != null) {
      yield r'date';
      yield serializers.serialize(
        object.date,
        specifiedType: const FullType(DateTime),
      );
    }
    if (object.endDate != null) {
      yield r'end_date';
      yield serializers.serialize(
        object.endDate,
        specifiedType: const FullType(DateTime),
      );
    }
    if (object.extensionDate != null) {
      yield r'extension_date';
      yield serializers.serialize(
        object.extensionDate,
        specifiedType: const FullType(DateTime),
      );
    }
    if (object.repeatFreq != null) {
      yield r'repeat_freq';
      yield serializers.serialize(
        object.repeatFreq,
        specifiedType: const FullType(BillRepeatFrequency),
      );
    }
    if (object.skip != null) {
      yield r'skip';
      yield serializers.serialize(
        object.skip,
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
    BillUpdate object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required BillUpdateBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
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
        case r'name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.name = valueDes;
          break;
        case r'amount_min':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.amountMin = valueDes;
          break;
        case r'amount_max':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.amountMax = valueDes;
          break;
        case r'date':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DateTime),
          ) as DateTime?;
          if (valueDes == null) continue;
          result.date = valueDes;
          break;
        case r'end_date':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DateTime),
          ) as DateTime?;
          if (valueDes == null) continue;
          result.endDate = valueDes;
          break;
        case r'extension_date':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DateTime),
          ) as DateTime?;
          if (valueDes == null) continue;
          result.extensionDate = valueDes;
          break;
        case r'repeat_freq':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BillRepeatFrequency),
          ) as BillRepeatFrequency?;
          if (valueDes == null) continue;
          result.repeatFreq = valueDes;
          break;
        case r'skip':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.skip = valueDes;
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
  BillUpdate deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = BillUpdateBuilder();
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

