//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'autocomplete_account.g.dart';

/// AutocompleteAccount
///
/// Properties:
/// * [id] 
/// * [name] - Name of the account found by an auto-complete search.
/// * [nameWithBalance] - Asset accounts and liabilities have a second field with the given date's account balance in the account currency or primary currency.
/// * [active] - Is the bill active or not?
/// * [type] - Account type of the account found by the auto-complete search.
/// * [currencyId] - ID for the currency used by this account. If the user prefers amounts converted to their primary currency, this primary currency is used instead.
/// * [currencyName] - Currency name for the currency used by this account. If the user prefers amounts converted to their primary currency, this primary currency is used instead.
/// * [currencyCode] - Currency code for the currency used by this account. If the user prefers amounts converted to their primary currency, this primary currency is used instead.
/// * [currencySymbol] - Currency symbol for the currency used by this account. If the user prefers amounts converted to their primary currency, this primary currency is used instead.
/// * [currencyDecimalPlaces] - Number of decimal places for the currency used by this account. If the user prefers amounts converted to their primary currency, this primary currency is used instead.
/// * [accountCurrencyId] - ID for the currency used by this account. Even if \"convertToPrimary\" is on, the account currency ID is displayed here.
/// * [accountCurrencyName] - Name for the currency used by this account. Even if \"convertToPrimary\" is on, the account currency name is displayed here.
/// * [accountCurrencyCode] - Code for the currency used by this account. Even if \"convertToPrimary\" is on, the account currency code is displayed here.
/// * [accountCurrencySymbol] - Code for the currency used by this account. Even if \"convertToPrimary\" is on, the account currency code is displayed here.
/// * [accountCurrencyDecimalPlaces] - Number of decimal places for the currency used by this account. Even if \"convertToPrimary\" is on, the account currency code is displayed here.
@BuiltValue()
abstract class AutocompleteAccount implements Built<AutocompleteAccount, AutocompleteAccountBuilder> {
  @BuiltValueField(wireName: r'id')
  String get id;

  /// Name of the account found by an auto-complete search.
  @BuiltValueField(wireName: r'name')
  String get name;

  /// Asset accounts and liabilities have a second field with the given date's account balance in the account currency or primary currency.
  @BuiltValueField(wireName: r'name_with_balance')
  String get nameWithBalance;

  /// Is the bill active or not?
  @BuiltValueField(wireName: r'active')
  bool? get active;

  /// Account type of the account found by the auto-complete search.
  @BuiltValueField(wireName: r'type')
  String get type;

  /// ID for the currency used by this account. If the user prefers amounts converted to their primary currency, this primary currency is used instead.
  @BuiltValueField(wireName: r'currency_id')
  String get currencyId;

  /// Currency name for the currency used by this account. If the user prefers amounts converted to their primary currency, this primary currency is used instead.
  @BuiltValueField(wireName: r'currency_name')
  String get currencyName;

  /// Currency code for the currency used by this account. If the user prefers amounts converted to their primary currency, this primary currency is used instead.
  @BuiltValueField(wireName: r'currency_code')
  String get currencyCode;

  /// Currency symbol for the currency used by this account. If the user prefers amounts converted to their primary currency, this primary currency is used instead.
  @BuiltValueField(wireName: r'currency_symbol')
  String get currencySymbol;

  /// Number of decimal places for the currency used by this account. If the user prefers amounts converted to their primary currency, this primary currency is used instead.
  @BuiltValueField(wireName: r'currency_decimal_places')
  int get currencyDecimalPlaces;

  /// ID for the currency used by this account. Even if \"convertToPrimary\" is on, the account currency ID is displayed here.
  @BuiltValueField(wireName: r'account_currency_id')
  String? get accountCurrencyId;

  /// Name for the currency used by this account. Even if \"convertToPrimary\" is on, the account currency name is displayed here.
  @BuiltValueField(wireName: r'account_currency_name')
  String? get accountCurrencyName;

  /// Code for the currency used by this account. Even if \"convertToPrimary\" is on, the account currency code is displayed here.
  @BuiltValueField(wireName: r'account_currency_code')
  String? get accountCurrencyCode;

  /// Code for the currency used by this account. Even if \"convertToPrimary\" is on, the account currency code is displayed here.
  @BuiltValueField(wireName: r'account_currency_symbol')
  String? get accountCurrencySymbol;

  /// Number of decimal places for the currency used by this account. Even if \"convertToPrimary\" is on, the account currency code is displayed here.
  @BuiltValueField(wireName: r'account_currency_decimal_places')
  int? get accountCurrencyDecimalPlaces;

  AutocompleteAccount._();

  factory AutocompleteAccount([void updates(AutocompleteAccountBuilder b)]) = _$AutocompleteAccount;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(AutocompleteAccountBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<AutocompleteAccount> get serializer => _$AutocompleteAccountSerializer();
}

class _$AutocompleteAccountSerializer implements PrimitiveSerializer<AutocompleteAccount> {
  @override
  final Iterable<Type> types = const [AutocompleteAccount, _$AutocompleteAccount];

  @override
  final String wireName = r'AutocompleteAccount';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    AutocompleteAccount object, {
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
    yield r'name_with_balance';
    yield serializers.serialize(
      object.nameWithBalance,
      specifiedType: const FullType(String),
    );
    if (object.active != null) {
      yield r'active';
      yield serializers.serialize(
        object.active,
        specifiedType: const FullType(bool),
      );
    }
    yield r'type';
    yield serializers.serialize(
      object.type,
      specifiedType: const FullType(String),
    );
    yield r'currency_id';
    yield serializers.serialize(
      object.currencyId,
      specifiedType: const FullType(String),
    );
    yield r'currency_name';
    yield serializers.serialize(
      object.currencyName,
      specifiedType: const FullType(String),
    );
    yield r'currency_code';
    yield serializers.serialize(
      object.currencyCode,
      specifiedType: const FullType(String),
    );
    yield r'currency_symbol';
    yield serializers.serialize(
      object.currencySymbol,
      specifiedType: const FullType(String),
    );
    yield r'currency_decimal_places';
    yield serializers.serialize(
      object.currencyDecimalPlaces,
      specifiedType: const FullType(int),
    );
    if (object.accountCurrencyId != null) {
      yield r'account_currency_id';
      yield serializers.serialize(
        object.accountCurrencyId,
        specifiedType: const FullType(String),
      );
    }
    if (object.accountCurrencyName != null) {
      yield r'account_currency_name';
      yield serializers.serialize(
        object.accountCurrencyName,
        specifiedType: const FullType(String),
      );
    }
    if (object.accountCurrencyCode != null) {
      yield r'account_currency_code';
      yield serializers.serialize(
        object.accountCurrencyCode,
        specifiedType: const FullType(String),
      );
    }
    if (object.accountCurrencySymbol != null) {
      yield r'account_currency_symbol';
      yield serializers.serialize(
        object.accountCurrencySymbol,
        specifiedType: const FullType(String),
      );
    }
    if (object.accountCurrencyDecimalPlaces != null) {
      yield r'account_currency_decimal_places';
      yield serializers.serialize(
        object.accountCurrencyDecimalPlaces,
        specifiedType: const FullType(int),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    AutocompleteAccount object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required AutocompleteAccountBuilder result,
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
            specifiedType: const FullType(String),
          ) as String;
          result.nameWithBalance = valueDes;
          break;
        case r'active':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.active = valueDes;
          break;
        case r'type':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.type = valueDes;
          break;
        case r'currency_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.currencyId = valueDes;
          break;
        case r'currency_name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.currencyName = valueDes;
          break;
        case r'currency_code':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.currencyCode = valueDes;
          break;
        case r'currency_symbol':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.currencySymbol = valueDes;
          break;
        case r'currency_decimal_places':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.currencyDecimalPlaces = valueDes;
          break;
        case r'account_currency_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.accountCurrencyId = valueDes;
          break;
        case r'account_currency_name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.accountCurrencyName = valueDes;
          break;
        case r'account_currency_code':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.accountCurrencyCode = valueDes;
          break;
        case r'account_currency_symbol':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.accountCurrencySymbol = valueDes;
          break;
        case r'account_currency_decimal_places':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.accountCurrencyDecimalPlaces = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  AutocompleteAccount deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = AutocompleteAccountBuilder();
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

