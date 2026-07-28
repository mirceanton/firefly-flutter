//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'basic_summary_entry.g.dart';

/// BasicSummaryEntry
///
/// Properties:
/// * [key] - This is a reference to the type of info shared, not influenced by translations or user preferences. The EUR value is a reference to the currency code. Possibilities are: balance-in-ABC, spent-in-ABC, earned-in-ABC, bills-paid-in-ABC, bills-unpaid-in-ABC, left-to-spend-in-ABC and net-worth-in-ABC.
/// * [title] - A translated title for the information shared.
/// * [monetaryValue] - The amount as a float.
/// * [currencyId] - The currency ID of the associated currency.
/// * [currencyCode] 
/// * [currencySymbol] 
/// * [currencyDecimalPlaces] - Number of decimals for the associated currency.
/// * [noAvailableBudgets] - True if there are no available budgets available.
/// * [valueParsed] - The amount formatted according to the users locale
/// * [localIcon] - Reference to a font-awesome icon without the fa- part.
/// * [subTitle] - A short explanation of the amounts origin. Already formatted according to the locale of the user or translated, if relevant.
@BuiltValue()
abstract class BasicSummaryEntry implements Built<BasicSummaryEntry, BasicSummaryEntryBuilder> {
  /// This is a reference to the type of info shared, not influenced by translations or user preferences. The EUR value is a reference to the currency code. Possibilities are: balance-in-ABC, spent-in-ABC, earned-in-ABC, bills-paid-in-ABC, bills-unpaid-in-ABC, left-to-spend-in-ABC and net-worth-in-ABC.
  @BuiltValueField(wireName: r'key')
  String? get key;

  /// A translated title for the information shared.
  @BuiltValueField(wireName: r'title')
  String? get title;

  /// The amount as a float.
  @BuiltValueField(wireName: r'monetary_value')
  double? get monetaryValue;

  /// The currency ID of the associated currency.
  @BuiltValueField(wireName: r'currency_id')
  String? get currencyId;

  @BuiltValueField(wireName: r'currency_code')
  String? get currencyCode;

  @BuiltValueField(wireName: r'currency_symbol')
  String? get currencySymbol;

  /// Number of decimals for the associated currency.
  @BuiltValueField(wireName: r'currency_decimal_places')
  int? get currencyDecimalPlaces;

  /// True if there are no available budgets available.
  @BuiltValueField(wireName: r'no_available_budgets')
  bool? get noAvailableBudgets;

  /// The amount formatted according to the users locale
  @BuiltValueField(wireName: r'value_parsed')
  String? get valueParsed;

  /// Reference to a font-awesome icon without the fa- part.
  @BuiltValueField(wireName: r'local_icon')
  String? get localIcon;

  /// A short explanation of the amounts origin. Already formatted according to the locale of the user or translated, if relevant.
  @BuiltValueField(wireName: r'sub_title')
  String? get subTitle;

  BasicSummaryEntry._();

  factory BasicSummaryEntry([void updates(BasicSummaryEntryBuilder b)]) = _$BasicSummaryEntry;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(BasicSummaryEntryBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<BasicSummaryEntry> get serializer => _$BasicSummaryEntrySerializer();
}

class _$BasicSummaryEntrySerializer implements PrimitiveSerializer<BasicSummaryEntry> {
  @override
  final Iterable<Type> types = const [BasicSummaryEntry, _$BasicSummaryEntry];

  @override
  final String wireName = r'BasicSummaryEntry';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    BasicSummaryEntry object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.key != null) {
      yield r'key';
      yield serializers.serialize(
        object.key,
        specifiedType: const FullType(String),
      );
    }
    if (object.title != null) {
      yield r'title';
      yield serializers.serialize(
        object.title,
        specifiedType: const FullType(String),
      );
    }
    if (object.monetaryValue != null) {
      yield r'monetary_value';
      yield serializers.serialize(
        object.monetaryValue,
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
    if (object.noAvailableBudgets != null) {
      yield r'no_available_budgets';
      yield serializers.serialize(
        object.noAvailableBudgets,
        specifiedType: const FullType(bool),
      );
    }
    if (object.valueParsed != null) {
      yield r'value_parsed';
      yield serializers.serialize(
        object.valueParsed,
        specifiedType: const FullType(String),
      );
    }
    if (object.localIcon != null) {
      yield r'local_icon';
      yield serializers.serialize(
        object.localIcon,
        specifiedType: const FullType(String),
      );
    }
    if (object.subTitle != null) {
      yield r'sub_title';
      yield serializers.serialize(
        object.subTitle,
        specifiedType: const FullType(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    BasicSummaryEntry object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required BasicSummaryEntryBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'key':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.key = valueDes;
          break;
        case r'title':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.title = valueDes;
          break;
        case r'monetary_value':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(double),
          ) as double?;
          if (valueDes == null) continue;
          result.monetaryValue = valueDes;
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
        case r'no_available_budgets':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.noAvailableBudgets = valueDes;
          break;
        case r'value_parsed':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.valueParsed = valueDes;
          break;
        case r'local_icon':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.localIcon = valueDes;
          break;
        case r'sub_title':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.subTitle = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  BasicSummaryEntry deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = BasicSummaryEntryBuilder();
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

