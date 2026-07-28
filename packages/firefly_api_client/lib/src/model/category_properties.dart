//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:firefly_api_client/src/model/array_entry_with_currency_and_sum.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'category_properties.g.dart';

/// CategoryProperties
///
/// Properties:
/// * [createdAt] 
/// * [updatedAt] 
/// * [name] 
/// * [notes] 
/// * [objectHasCurrencySetting] - This object never has its own currency setting, so this value is always false.
/// * [primaryCurrencyId] - The currency ID of the administration's primary currency.
/// * [primaryCurrencyName] - The currency name of the administration's primary currency.
/// * [primaryCurrencyCode] - The currency code of the administration's primary currency.
/// * [primaryCurrencySymbol] - The currency symbol of the administration's primary currency.
/// * [primaryCurrencyDecimalPlaces] - The currency decimal places of the administration's primary currency.
/// * [spent] - Amount(s) spent in the currencies in the database for this category. ONLY present when start and date are set.
/// * [pcSpent] - Amount(s) spent in the primary currency in the database for this category. ONLY present when start and date are set. 
/// * [earned] - Amount(s) earned in the currencies in the database for this category. ONLY present when start and date are set.
/// * [pcEarned] - Amount(s) earned in the primary currency in the database for this category. ONLY present when start and date are set. 
/// * [transferred] - Amount(s) transferred in the currencies in the database for this category. ONLY present when start and date are set. 
/// * [pcTransferred] - Amount(s) transferred in primary currency in the database for this category. ONLY present when start and date are set. 
@BuiltValue()
abstract class CategoryProperties implements Built<CategoryProperties, CategoryPropertiesBuilder> {
  @BuiltValueField(wireName: r'created_at')
  DateTime? get createdAt;

  @BuiltValueField(wireName: r'updated_at')
  DateTime? get updatedAt;

  @BuiltValueField(wireName: r'name')
  String get name;

  @BuiltValueField(wireName: r'notes')
  String? get notes;

  /// This object never has its own currency setting, so this value is always false.
  @BuiltValueField(wireName: r'object_has_currency_setting')
  bool? get objectHasCurrencySetting;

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

  /// Amount(s) spent in the currencies in the database for this category. ONLY present when start and date are set.
  @BuiltValueField(wireName: r'spent')
  BuiltList<ArrayEntryWithCurrencyAndSum>? get spent;

  /// Amount(s) spent in the primary currency in the database for this category. ONLY present when start and date are set. 
  @BuiltValueField(wireName: r'pc_spent')
  BuiltList<ArrayEntryWithCurrencyAndSum>? get pcSpent;

  /// Amount(s) earned in the currencies in the database for this category. ONLY present when start and date are set.
  @BuiltValueField(wireName: r'earned')
  BuiltList<ArrayEntryWithCurrencyAndSum>? get earned;

  /// Amount(s) earned in the primary currency in the database for this category. ONLY present when start and date are set. 
  @BuiltValueField(wireName: r'pc_earned')
  BuiltList<ArrayEntryWithCurrencyAndSum>? get pcEarned;

  /// Amount(s) transferred in the currencies in the database for this category. ONLY present when start and date are set. 
  @BuiltValueField(wireName: r'transferred')
  BuiltList<ArrayEntryWithCurrencyAndSum>? get transferred;

  /// Amount(s) transferred in primary currency in the database for this category. ONLY present when start and date are set. 
  @BuiltValueField(wireName: r'pc_transferred')
  BuiltList<ArrayEntryWithCurrencyAndSum>? get pcTransferred;

  CategoryProperties._();

  factory CategoryProperties([void updates(CategoryPropertiesBuilder b)]) = _$CategoryProperties;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(CategoryPropertiesBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<CategoryProperties> get serializer => _$CategoryPropertiesSerializer();
}

class _$CategoryPropertiesSerializer implements PrimitiveSerializer<CategoryProperties> {
  @override
  final Iterable<Type> types = const [CategoryProperties, _$CategoryProperties];

  @override
  final String wireName = r'CategoryProperties';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    CategoryProperties object, {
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
    if (object.notes != null) {
      yield r'notes';
      yield serializers.serialize(
        object.notes,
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
    if (object.earned != null) {
      yield r'earned';
      yield serializers.serialize(
        object.earned,
        specifiedType: const FullType(BuiltList, [FullType(ArrayEntryWithCurrencyAndSum)]),
      );
    }
    if (object.pcEarned != null) {
      yield r'pc_earned';
      yield serializers.serialize(
        object.pcEarned,
        specifiedType: const FullType(BuiltList, [FullType(ArrayEntryWithCurrencyAndSum)]),
      );
    }
    if (object.transferred != null) {
      yield r'transferred';
      yield serializers.serialize(
        object.transferred,
        specifiedType: const FullType(BuiltList, [FullType(ArrayEntryWithCurrencyAndSum)]),
      );
    }
    if (object.pcTransferred != null) {
      yield r'pc_transferred';
      yield serializers.serialize(
        object.pcTransferred,
        specifiedType: const FullType(BuiltList, [FullType(ArrayEntryWithCurrencyAndSum)]),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    CategoryProperties object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required CategoryPropertiesBuilder result,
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
        case r'notes':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.notes = valueDes;
          break;
        case r'object_has_currency_setting':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.objectHasCurrencySetting = valueDes;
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
        case r'earned':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(ArrayEntryWithCurrencyAndSum)]),
          ) as BuiltList<ArrayEntryWithCurrencyAndSum>?;
          if (valueDes == null) continue;
          result.earned.replace(valueDes);
          break;
        case r'pc_earned':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(ArrayEntryWithCurrencyAndSum)]),
          ) as BuiltList<ArrayEntryWithCurrencyAndSum>?;
          if (valueDes == null) continue;
          result.pcEarned.replace(valueDes);
          break;
        case r'transferred':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(ArrayEntryWithCurrencyAndSum)]),
          ) as BuiltList<ArrayEntryWithCurrencyAndSum>?;
          if (valueDes == null) continue;
          result.transferred.replace(valueDes);
          break;
        case r'pc_transferred':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(ArrayEntryWithCurrencyAndSum)]),
          ) as BuiltList<ArrayEntryWithCurrencyAndSum>?;
          if (valueDes == null) continue;
          result.pcTransferred.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  CategoryProperties deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = CategoryPropertiesBuilder();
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

