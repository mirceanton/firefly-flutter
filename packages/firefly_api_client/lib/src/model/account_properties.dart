//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:firefly_api_client/src/model/account_role_property.dart';
import 'package:firefly_api_client/src/model/credit_card_type_property.dart';
import 'package:firefly_api_client/src/model/interest_period_property.dart';
import 'package:firefly_api_client/src/model/liability_direction_property.dart';
import 'package:firefly_api_client/src/model/liability_type_property.dart';
import 'package:firefly_api_client/src/model/short_account_type_property.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'account_properties.g.dart';

/// AccountProperties
///
/// Properties:
/// * [createdAt] 
/// * [updatedAt] 
/// * [active] 
/// * [order] - Order of the account. Is NULL if account is not asset or liability.
/// * [name] 
/// * [type] 
/// * [accountRole] 
/// * [objectGroupId] - The group ID of the group this object is part of. NULL if no group.
/// * [objectGroupOrder] - The order of the group. At least 1, for the highest sorting.
/// * [objectGroupTitle] - The name of the group. NULL if no group.
/// * [objectHasCurrencySetting] - Indicates whether the account has a currency setting. If false, the account uses the administration's primary currency. Asset accounts and liability accounts always have a currency setting, while expense and revenue accounts do not.
/// * [currencyId] - The currency ID of the currency associated with this object.
/// * [currencyName] - The currency name of the currency associated with this object.
/// * [currencyCode] - The currency code of the currency associated with this object.
/// * [currencySymbol] 
/// * [currencyDecimalPlaces] 
/// * [primaryCurrencyId] - The currency ID of the administration's primary currency.
/// * [primaryCurrencyName] - The currency name of the administration's primary currency.
/// * [primaryCurrencyCode] - The currency code of the administration's primary currency.
/// * [primaryCurrencySymbol] - The currency symbol of the administration's primary currency.
/// * [primaryCurrencyDecimalPlaces] - The currency decimal places of the administration's primary currency.
/// * [currentBalance] - The current balance of the account in the account's currency. If the account has no currency, this is the balance in the administration's primary currency. Either way, the `currency_*` fields reflect the currency used.
/// * [pcCurrentBalance] - The current balance of the account in the administration's primary currency. The `primary_currency_*` fields reflect the currency used. This field is NULL if the user does have 'convert to primary' set to true in their settings.
/// * [balanceDifference] - If you submit a start AND end date, this will be the difference between those two moments.
/// * [pcBalanceDifference] - If you submit a start AND end date, this will be the difference in the currency of the account or the administration's primary currency between those two moments.
/// * [openingBalance] - Represents the opening balance, the initial amount this account holds in the currency of the account or the administration's primary currency if the account has no currency. Either way, the `currency_*` fields reflect the currency used.
/// * [pcOpeningBalance] - The opening balance of the account in the administration's primary currency (pc). The `primary_currency_*` fields reflect the currency used. This field is NULL if the user does have 'convert to primary' set to true in their settings.
/// * [virtualBalance] - The virtual balance of the account in the account's currency or the administration's primary currency if the account has no currency.
/// * [pcVirtualBalance] - The virtual balance of the account in the administration's primary currency (pc). The `primary_currency_*` fields reflect the currency used. This field is NULL if the user does have 'convert to primary' set to true in their settings.
/// * [debtAmount] - In liability accounts (loans, debts and mortgages), this is the amount of debt in the account's currency (see the `currency_*` fields). In asset accounts, this is NULL.
/// * [pcDebtAmount] - In liability accounts (loans, debts and mortgages), this is the amount of debt in the administration's primary currency (see the `currency_*` fields. In asset accounts, this is NULL.
/// * [currentBalanceDate] - The timestamp for this date is always 23:59:59, to indicate it's the balance at the very END of that particular day.
/// * [notes] 
/// * [monthlyPaymentDate] - Mandatory when the account_role is ccAsset. Moment at which CC payment installments are asked for by the bank.
/// * [creditCardType] 
/// * [accountNumber] 
/// * [iban] 
/// * [bic] 
/// * [openingBalanceDate] - Represents the date of the opening balance.
/// * [liabilityType] 
/// * [liabilityDirection] 
/// * [interest] - Mandatory when type is liability. Interest percentage.
/// * [interestPeriod] 
/// * [includeNetWorth] 
/// * [longitude] - Latitude of the accounts's location, if applicable. Can be used to draw a map.
/// * [latitude] - Latitude of the accounts's location, if applicable. Can be used to draw a map.
/// * [zoomLevel] - Zoom level for the map, if drawn. This to set the box right. Unfortunately this is a proprietary value because each map provider has different zoom levels.
/// * [lastActivity] - Last activity of the account.
@BuiltValue()
abstract class AccountProperties implements Built<AccountProperties, AccountPropertiesBuilder> {
  @BuiltValueField(wireName: r'created_at')
  DateTime? get createdAt;

  @BuiltValueField(wireName: r'updated_at')
  DateTime? get updatedAt;

  @BuiltValueField(wireName: r'active')
  bool? get active;

  /// Order of the account. Is NULL if account is not asset or liability.
  @BuiltValueField(wireName: r'order')
  int? get order;

  @BuiltValueField(wireName: r'name')
  String get name;

  @BuiltValueField(wireName: r'type')
  ShortAccountTypeProperty get type;
  // enum typeEnum {  asset,  expense,  import,  revenue,  cash,  liability,  liabilities,  initial-balance,  reconciliation,  };

  @BuiltValueField(wireName: r'account_role')
  AccountRoleProperty? get accountRole;
  // enum accountRoleEnum {  defaultAsset,  sharedAsset,  savingAsset,  ccAsset,  cashWalletAsset,  ,  };

  /// The group ID of the group this object is part of. NULL if no group.
  @BuiltValueField(wireName: r'object_group_id')
  String? get objectGroupId;

  /// The order of the group. At least 1, for the highest sorting.
  @BuiltValueField(wireName: r'object_group_order')
  int? get objectGroupOrder;

  /// The name of the group. NULL if no group.
  @BuiltValueField(wireName: r'object_group_title')
  String? get objectGroupTitle;

  /// Indicates whether the account has a currency setting. If false, the account uses the administration's primary currency. Asset accounts and liability accounts always have a currency setting, while expense and revenue accounts do not.
  @BuiltValueField(wireName: r'object_has_currency_setting')
  bool? get objectHasCurrencySetting;

  /// The currency ID of the currency associated with this object.
  @BuiltValueField(wireName: r'currency_id')
  String? get currencyId;

  /// The currency name of the currency associated with this object.
  @BuiltValueField(wireName: r'currency_name')
  String? get currencyName;

  /// The currency code of the currency associated with this object.
  @BuiltValueField(wireName: r'currency_code')
  String? get currencyCode;

  @BuiltValueField(wireName: r'currency_symbol')
  String? get currencySymbol;

  @BuiltValueField(wireName: r'currency_decimal_places')
  int? get currencyDecimalPlaces;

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

  /// The current balance of the account in the account's currency. If the account has no currency, this is the balance in the administration's primary currency. Either way, the `currency_*` fields reflect the currency used.
  @BuiltValueField(wireName: r'current_balance')
  String? get currentBalance;

  /// The current balance of the account in the administration's primary currency. The `primary_currency_*` fields reflect the currency used. This field is NULL if the user does have 'convert to primary' set to true in their settings.
  @BuiltValueField(wireName: r'pc_current_balance')
  String? get pcCurrentBalance;

  /// If you submit a start AND end date, this will be the difference between those two moments.
  @BuiltValueField(wireName: r'balance_difference')
  String? get balanceDifference;

  /// If you submit a start AND end date, this will be the difference in the currency of the account or the administration's primary currency between those two moments.
  @BuiltValueField(wireName: r'pc_balance_difference')
  String? get pcBalanceDifference;

  /// Represents the opening balance, the initial amount this account holds in the currency of the account or the administration's primary currency if the account has no currency. Either way, the `currency_*` fields reflect the currency used.
  @BuiltValueField(wireName: r'opening_balance')
  String? get openingBalance;

  /// The opening balance of the account in the administration's primary currency (pc). The `primary_currency_*` fields reflect the currency used. This field is NULL if the user does have 'convert to primary' set to true in their settings.
  @BuiltValueField(wireName: r'pc_opening_balance')
  String? get pcOpeningBalance;

  /// The virtual balance of the account in the account's currency or the administration's primary currency if the account has no currency.
  @BuiltValueField(wireName: r'virtual_balance')
  String? get virtualBalance;

  /// The virtual balance of the account in the administration's primary currency (pc). The `primary_currency_*` fields reflect the currency used. This field is NULL if the user does have 'convert to primary' set to true in their settings.
  @BuiltValueField(wireName: r'pc_virtual_balance')
  String? get pcVirtualBalance;

  /// In liability accounts (loans, debts and mortgages), this is the amount of debt in the account's currency (see the `currency_*` fields). In asset accounts, this is NULL.
  @BuiltValueField(wireName: r'debt_amount')
  String? get debtAmount;

  /// In liability accounts (loans, debts and mortgages), this is the amount of debt in the administration's primary currency (see the `currency_*` fields. In asset accounts, this is NULL.
  @BuiltValueField(wireName: r'pc_debt_amount')
  String? get pcDebtAmount;

  /// The timestamp for this date is always 23:59:59, to indicate it's the balance at the very END of that particular day.
  @BuiltValueField(wireName: r'current_balance_date')
  DateTime? get currentBalanceDate;

  @BuiltValueField(wireName: r'notes')
  String? get notes;

  /// Mandatory when the account_role is ccAsset. Moment at which CC payment installments are asked for by the bank.
  @BuiltValueField(wireName: r'monthly_payment_date')
  DateTime? get monthlyPaymentDate;

  @BuiltValueField(wireName: r'credit_card_type')
  CreditCardTypeProperty? get creditCardType;
  // enum creditCardTypeEnum {  monthlyFull,  ,  };

  @BuiltValueField(wireName: r'account_number')
  String? get accountNumber;

  @BuiltValueField(wireName: r'iban')
  String? get iban;

  @BuiltValueField(wireName: r'bic')
  String? get bic;

  /// Represents the date of the opening balance.
  @BuiltValueField(wireName: r'opening_balance_date')
  DateTime? get openingBalanceDate;

  @BuiltValueField(wireName: r'liability_type')
  LiabilityTypeProperty? get liabilityType;
  // enum liabilityTypeEnum {  loan,  debt,  mortgage,  ,  };

  @BuiltValueField(wireName: r'liability_direction')
  LiabilityDirectionProperty? get liabilityDirection;
  // enum liabilityDirectionEnum {  credit,  debit,  ,  };

  /// Mandatory when type is liability. Interest percentage.
  @BuiltValueField(wireName: r'interest')
  String? get interest;

  @BuiltValueField(wireName: r'interest_period')
  InterestPeriodProperty? get interestPeriod;
  // enum interestPeriodEnum {  daily,  weekly,  monthly,  quarterly,  half-year,  yearly,  ,  };

  @BuiltValueField(wireName: r'include_net_worth')
  bool? get includeNetWorth;

  /// Latitude of the accounts's location, if applicable. Can be used to draw a map.
  @BuiltValueField(wireName: r'longitude')
  double? get longitude;

  /// Latitude of the accounts's location, if applicable. Can be used to draw a map.
  @BuiltValueField(wireName: r'latitude')
  double? get latitude;

  /// Zoom level for the map, if drawn. This to set the box right. Unfortunately this is a proprietary value because each map provider has different zoom levels.
  @BuiltValueField(wireName: r'zoom_level')
  int? get zoomLevel;

  /// Last activity of the account.
  @BuiltValueField(wireName: r'last_activity')
  DateTime? get lastActivity;

  AccountProperties._();

  factory AccountProperties([void updates(AccountPropertiesBuilder b)]) = _$AccountProperties;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(AccountPropertiesBuilder b) => b
      ..active = true
      ..includeNetWorth = true;

  @BuiltValueSerializer(custom: true)
  static Serializer<AccountProperties> get serializer => _$AccountPropertiesSerializer();
}

class _$AccountPropertiesSerializer implements PrimitiveSerializer<AccountProperties> {
  @override
  final Iterable<Type> types = const [AccountProperties, _$AccountProperties];

  @override
  final String wireName = r'AccountProperties';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    AccountProperties object, {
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
        specifiedType: const FullType.nullable(int),
      );
    }
    yield r'name';
    yield serializers.serialize(
      object.name,
      specifiedType: const FullType(String),
    );
    yield r'type';
    yield serializers.serialize(
      object.type,
      specifiedType: const FullType(ShortAccountTypeProperty),
    );
    if (object.accountRole != null) {
      yield r'account_role';
      yield serializers.serialize(
        object.accountRole,
        specifiedType: const FullType.nullable(AccountRoleProperty),
      );
    }
    if (object.objectGroupId != null) {
      yield r'object_group_id';
      yield serializers.serialize(
        object.objectGroupId,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.objectGroupOrder != null) {
      yield r'object_group_order';
      yield serializers.serialize(
        object.objectGroupOrder,
        specifiedType: const FullType.nullable(int),
      );
    }
    if (object.objectGroupTitle != null) {
      yield r'object_group_title';
      yield serializers.serialize(
        object.objectGroupTitle,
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
    if (object.currencyId != null) {
      yield r'currency_id';
      yield serializers.serialize(
        object.currencyId,
        specifiedType: const FullType(String),
      );
    }
    if (object.currencyName != null) {
      yield r'currency_name';
      yield serializers.serialize(
        object.currencyName,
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
    if (object.currentBalance != null) {
      yield r'current_balance';
      yield serializers.serialize(
        object.currentBalance,
        specifiedType: const FullType(String),
      );
    }
    if (object.pcCurrentBalance != null) {
      yield r'pc_current_balance';
      yield serializers.serialize(
        object.pcCurrentBalance,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.balanceDifference != null) {
      yield r'balance_difference';
      yield serializers.serialize(
        object.balanceDifference,
        specifiedType: const FullType(String),
      );
    }
    if (object.pcBalanceDifference != null) {
      yield r'pc_balance_difference';
      yield serializers.serialize(
        object.pcBalanceDifference,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.openingBalance != null) {
      yield r'opening_balance';
      yield serializers.serialize(
        object.openingBalance,
        specifiedType: const FullType(String),
      );
    }
    if (object.pcOpeningBalance != null) {
      yield r'pc_opening_balance';
      yield serializers.serialize(
        object.pcOpeningBalance,
        specifiedType: const FullType(String),
      );
    }
    if (object.virtualBalance != null) {
      yield r'virtual_balance';
      yield serializers.serialize(
        object.virtualBalance,
        specifiedType: const FullType(String),
      );
    }
    if (object.pcVirtualBalance != null) {
      yield r'pc_virtual_balance';
      yield serializers.serialize(
        object.pcVirtualBalance,
        specifiedType: const FullType(String),
      );
    }
    if (object.debtAmount != null) {
      yield r'debt_amount';
      yield serializers.serialize(
        object.debtAmount,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.pcDebtAmount != null) {
      yield r'pc_debt_amount';
      yield serializers.serialize(
        object.pcDebtAmount,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.currentBalanceDate != null) {
      yield r'current_balance_date';
      yield serializers.serialize(
        object.currentBalanceDate,
        specifiedType: const FullType(DateTime),
      );
    }
    if (object.notes != null) {
      yield r'notes';
      yield serializers.serialize(
        object.notes,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.monthlyPaymentDate != null) {
      yield r'monthly_payment_date';
      yield serializers.serialize(
        object.monthlyPaymentDate,
        specifiedType: const FullType.nullable(DateTime),
      );
    }
    if (object.creditCardType != null) {
      yield r'credit_card_type';
      yield serializers.serialize(
        object.creditCardType,
        specifiedType: const FullType.nullable(CreditCardTypeProperty),
      );
    }
    if (object.accountNumber != null) {
      yield r'account_number';
      yield serializers.serialize(
        object.accountNumber,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.iban != null) {
      yield r'iban';
      yield serializers.serialize(
        object.iban,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.bic != null) {
      yield r'bic';
      yield serializers.serialize(
        object.bic,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.openingBalanceDate != null) {
      yield r'opening_balance_date';
      yield serializers.serialize(
        object.openingBalanceDate,
        specifiedType: const FullType.nullable(DateTime),
      );
    }
    if (object.liabilityType != null) {
      yield r'liability_type';
      yield serializers.serialize(
        object.liabilityType,
        specifiedType: const FullType.nullable(LiabilityTypeProperty),
      );
    }
    if (object.liabilityDirection != null) {
      yield r'liability_direction';
      yield serializers.serialize(
        object.liabilityDirection,
        specifiedType: const FullType.nullable(LiabilityDirectionProperty),
      );
    }
    if (object.interest != null) {
      yield r'interest';
      yield serializers.serialize(
        object.interest,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.interestPeriod != null) {
      yield r'interest_period';
      yield serializers.serialize(
        object.interestPeriod,
        specifiedType: const FullType.nullable(InterestPeriodProperty),
      );
    }
    if (object.includeNetWorth != null) {
      yield r'include_net_worth';
      yield serializers.serialize(
        object.includeNetWorth,
        specifiedType: const FullType(bool),
      );
    }
    if (object.longitude != null) {
      yield r'longitude';
      yield serializers.serialize(
        object.longitude,
        specifiedType: const FullType.nullable(double),
      );
    }
    if (object.latitude != null) {
      yield r'latitude';
      yield serializers.serialize(
        object.latitude,
        specifiedType: const FullType.nullable(double),
      );
    }
    if (object.zoomLevel != null) {
      yield r'zoom_level';
      yield serializers.serialize(
        object.zoomLevel,
        specifiedType: const FullType.nullable(int),
      );
    }
    if (object.lastActivity != null) {
      yield r'last_activity';
      yield serializers.serialize(
        object.lastActivity,
        specifiedType: const FullType.nullable(DateTime),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    AccountProperties object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required AccountPropertiesBuilder result,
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
        case r'name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.name = valueDes;
          break;
        case r'type':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(ShortAccountTypeProperty),
          ) as ShortAccountTypeProperty;
          result.type = valueDes;
          break;
        case r'account_role':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(AccountRoleProperty),
          ) as AccountRoleProperty?;
          if (valueDes == null) continue;
          result.accountRole = valueDes;
          break;
        case r'object_group_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.objectGroupId = valueDes;
          break;
        case r'object_group_order':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.objectGroupOrder = valueDes;
          break;
        case r'object_group_title':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.objectGroupTitle = valueDes;
          break;
        case r'object_has_currency_setting':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.objectHasCurrencySetting = valueDes;
          break;
        case r'currency_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.currencyId = valueDes;
          break;
        case r'currency_name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.currencyName = valueDes;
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
        case r'current_balance':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.currentBalance = valueDes;
          break;
        case r'pc_current_balance':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.pcCurrentBalance = valueDes;
          break;
        case r'balance_difference':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.balanceDifference = valueDes;
          break;
        case r'pc_balance_difference':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.pcBalanceDifference = valueDes;
          break;
        case r'opening_balance':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.openingBalance = valueDes;
          break;
        case r'pc_opening_balance':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.pcOpeningBalance = valueDes;
          break;
        case r'virtual_balance':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.virtualBalance = valueDes;
          break;
        case r'pc_virtual_balance':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.pcVirtualBalance = valueDes;
          break;
        case r'debt_amount':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.debtAmount = valueDes;
          break;
        case r'pc_debt_amount':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.pcDebtAmount = valueDes;
          break;
        case r'current_balance_date':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DateTime),
          ) as DateTime?;
          if (valueDes == null) continue;
          result.currentBalanceDate = valueDes;
          break;
        case r'notes':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.notes = valueDes;
          break;
        case r'monthly_payment_date':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DateTime),
          ) as DateTime?;
          if (valueDes == null) continue;
          result.monthlyPaymentDate = valueDes;
          break;
        case r'credit_card_type':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(CreditCardTypeProperty),
          ) as CreditCardTypeProperty?;
          if (valueDes == null) continue;
          result.creditCardType = valueDes;
          break;
        case r'account_number':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.accountNumber = valueDes;
          break;
        case r'iban':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.iban = valueDes;
          break;
        case r'bic':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.bic = valueDes;
          break;
        case r'opening_balance_date':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DateTime),
          ) as DateTime?;
          if (valueDes == null) continue;
          result.openingBalanceDate = valueDes;
          break;
        case r'liability_type':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(LiabilityTypeProperty),
          ) as LiabilityTypeProperty?;
          if (valueDes == null) continue;
          result.liabilityType = valueDes;
          break;
        case r'liability_direction':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(LiabilityDirectionProperty),
          ) as LiabilityDirectionProperty?;
          if (valueDes == null) continue;
          result.liabilityDirection = valueDes;
          break;
        case r'interest':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.interest = valueDes;
          break;
        case r'interest_period':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(InterestPeriodProperty),
          ) as InterestPeriodProperty?;
          if (valueDes == null) continue;
          result.interestPeriod = valueDes;
          break;
        case r'include_net_worth':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.includeNetWorth = valueDes;
          break;
        case r'longitude':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(double),
          ) as double?;
          if (valueDes == null) continue;
          result.longitude = valueDes;
          break;
        case r'latitude':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(double),
          ) as double?;
          if (valueDes == null) continue;
          result.latitude = valueDes;
          break;
        case r'zoom_level':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.zoomLevel = valueDes;
          break;
        case r'last_activity':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DateTime),
          ) as DateTime?;
          if (valueDes == null) continue;
          result.lastActivity = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  AccountProperties deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = AccountPropertiesBuilder();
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

