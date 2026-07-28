//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'autocomplete_piggy_balance.g.dart';

/// AutocompletePiggyBalance
///
/// Properties:
/// * [id] 
/// * [name] - Name of the piggy bank found by an auto-complete search.
/// * [nameWithBalance] - Name of the piggy bank found by an auto-complete search, including the currently saved amount and the target amount.
/// * [currencyId] - Currency ID for the currency used by this piggy bank. This will always be the piggy bank's currency, never the primary currency.
/// * [currencyCode] - Currency code for the currency used by this piggy bank. This will always be the piggy bank's currency, never the primary currency.
/// * [currencySymbol] - Currency symbol for the currency used by this piggy bank. This will always be the piggy bank's currency, never the primary currency.
/// * [currencyDecimalPlaces] - Currency decimal places for the currency used by this piggy bank. This will always be the piggy bank's currency, never the primary currency.
/// * [objectGroupId] - The group ID of the group this object is part of. NULL if no group.
/// * [objectGroupTitle] - The name of the group. NULL if no group.
@BuiltValue()
abstract class AutocompletePiggyBalance implements Built<AutocompletePiggyBalance, AutocompletePiggyBalanceBuilder> {
  @BuiltValueField(wireName: r'id')
  String get id;

  /// Name of the piggy bank found by an auto-complete search.
  @BuiltValueField(wireName: r'name')
  String get name;

  /// Name of the piggy bank found by an auto-complete search, including the currently saved amount and the target amount.
  @BuiltValueField(wireName: r'name_with_balance')
  String? get nameWithBalance;

  /// Currency ID for the currency used by this piggy bank. This will always be the piggy bank's currency, never the primary currency.
  @BuiltValueField(wireName: r'currency_id')
  String? get currencyId;

  /// Currency code for the currency used by this piggy bank. This will always be the piggy bank's currency, never the primary currency.
  @BuiltValueField(wireName: r'currency_code')
  String? get currencyCode;

  /// Currency symbol for the currency used by this piggy bank. This will always be the piggy bank's currency, never the primary currency.
  @BuiltValueField(wireName: r'currency_symbol')
  String? get currencySymbol;

  /// Currency decimal places for the currency used by this piggy bank. This will always be the piggy bank's currency, never the primary currency.
  @BuiltValueField(wireName: r'currency_decimal_places')
  int? get currencyDecimalPlaces;

  /// The group ID of the group this object is part of. NULL if no group.
  @BuiltValueField(wireName: r'object_group_id')
  String? get objectGroupId;

  /// The name of the group. NULL if no group.
  @BuiltValueField(wireName: r'object_group_title')
  String? get objectGroupTitle;

  AutocompletePiggyBalance._();

  factory AutocompletePiggyBalance([void updates(AutocompletePiggyBalanceBuilder b)]) = _$AutocompletePiggyBalance;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(AutocompletePiggyBalanceBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<AutocompletePiggyBalance> get serializer => _$AutocompletePiggyBalanceSerializer();
}

class _$AutocompletePiggyBalanceSerializer implements PrimitiveSerializer<AutocompletePiggyBalance> {
  @override
  final Iterable<Type> types = const [AutocompletePiggyBalance, _$AutocompletePiggyBalance];

  @override
  final String wireName = r'AutocompletePiggyBalance';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    AutocompletePiggyBalance object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(String),
    );
    yield r'name';
    yield serializers.serialize(
      object.name,
      specifiedType: const FullType(String),
    );
    if (object.nameWithBalance != null) {
      yield r'name_with_balance';
      yield serializers.serialize(
        object.nameWithBalance,
        specifiedType: const FullType(String),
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
    AutocompletePiggyBalance object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required AutocompletePiggyBalanceBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.id = valueDes;
          break;
        case r'name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.name = valueDes;
          break;
        case r'name_with_balance':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.nameWithBalance = valueDes;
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
  AutocompletePiggyBalance deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = AutocompletePiggyBalanceBuilder();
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

