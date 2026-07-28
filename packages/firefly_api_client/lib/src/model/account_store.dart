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

part 'account_store.g.dart';

/// AccountStore
///
/// Properties:
/// * [name] 
/// * [type] 
/// * [iban] 
/// * [bic] 
/// * [accountNumber] 
/// * [openingBalance] - Represents the opening balance, the initial amount this account holds.
/// * [openingBalanceDate] - Represents the date of the opening balance.
/// * [virtualBalance] 
/// * [currencyId] - Use either currency_id or currency_code. Defaults to the user's financial administration's currency.
/// * [currencyCode] - Use either currency_id or currency_code. Defaults to the user's financial administration's currency.
/// * [active] - If omitted, defaults to true.
/// * [order] - Order of the account
/// * [includeNetWorth] - If omitted, defaults to true.
/// * [accountRole] 
/// * [creditCardType] 
/// * [monthlyPaymentDate] - Mandatory when the account_role is ccAsset. Moment at which CC payment installments are asked for by the bank.
/// * [liabilityType] 
/// * [liabilityDirection] 
/// * [interest] - Mandatory when type is liability. Interest percentage.
/// * [interestPeriod] 
/// * [notes] 
/// * [latitude] - Latitude of the accounts's location, if applicable. Can be used to draw a map.
/// * [longitude] - Latitude of the accounts's location, if applicable. Can be used to draw a map.
/// * [zoomLevel] - Zoom level for the map, if drawn. This to set the box right. Unfortunately this is a proprietary value because each map provider has different zoom levels.
@BuiltValue()
abstract class AccountStore implements Built<AccountStore, AccountStoreBuilder> {
  @BuiltValueField(wireName: r'name')
  String get name;

  @BuiltValueField(wireName: r'type')
  ShortAccountTypeProperty get type;
  // enum typeEnum {  asset,  expense,  import,  revenue,  cash,  liability,  liabilities,  initial-balance,  reconciliation,  };

  @BuiltValueField(wireName: r'iban')
  String? get iban;

  @BuiltValueField(wireName: r'bic')
  String? get bic;

  @BuiltValueField(wireName: r'account_number')
  String? get accountNumber;

  /// Represents the opening balance, the initial amount this account holds.
  @BuiltValueField(wireName: r'opening_balance')
  String? get openingBalance;

  /// Represents the date of the opening balance.
  @BuiltValueField(wireName: r'opening_balance_date')
  DateTime? get openingBalanceDate;

  @BuiltValueField(wireName: r'virtual_balance')
  String? get virtualBalance;

  /// Use either currency_id or currency_code. Defaults to the user's financial administration's currency.
  @BuiltValueField(wireName: r'currency_id')
  String? get currencyId;

  /// Use either currency_id or currency_code. Defaults to the user's financial administration's currency.
  @BuiltValueField(wireName: r'currency_code')
  String? get currencyCode;

  /// If omitted, defaults to true.
  @BuiltValueField(wireName: r'active')
  bool? get active;

  /// Order of the account
  @BuiltValueField(wireName: r'order')
  int? get order;

  /// If omitted, defaults to true.
  @BuiltValueField(wireName: r'include_net_worth')
  bool? get includeNetWorth;

  @BuiltValueField(wireName: r'account_role')
  AccountRoleProperty? get accountRole;
  // enum accountRoleEnum {  defaultAsset,  sharedAsset,  savingAsset,  ccAsset,  cashWalletAsset,  ,  };

  @BuiltValueField(wireName: r'credit_card_type')
  CreditCardTypeProperty? get creditCardType;
  // enum creditCardTypeEnum {  monthlyFull,  ,  };

  /// Mandatory when the account_role is ccAsset. Moment at which CC payment installments are asked for by the bank.
  @BuiltValueField(wireName: r'monthly_payment_date')
  DateTime? get monthlyPaymentDate;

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

  @BuiltValueField(wireName: r'notes')
  String? get notes;

  /// Latitude of the accounts's location, if applicable. Can be used to draw a map.
  @BuiltValueField(wireName: r'latitude')
  double? get latitude;

  /// Latitude of the accounts's location, if applicable. Can be used to draw a map.
  @BuiltValueField(wireName: r'longitude')
  double? get longitude;

  /// Zoom level for the map, if drawn. This to set the box right. Unfortunately this is a proprietary value because each map provider has different zoom levels.
  @BuiltValueField(wireName: r'zoom_level')
  int? get zoomLevel;

  AccountStore._();

  factory AccountStore([void updates(AccountStoreBuilder b)]) = _$AccountStore;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(AccountStoreBuilder b) => b
      ..active = true
      ..includeNetWorth = true
      ..interest = '0';

  @BuiltValueSerializer(custom: true)
  static Serializer<AccountStore> get serializer => _$AccountStoreSerializer();
}

class _$AccountStoreSerializer implements PrimitiveSerializer<AccountStore> {
  @override
  final Iterable<Type> types = const [AccountStore, _$AccountStore];

  @override
  final String wireName = r'AccountStore';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    AccountStore object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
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
    if (object.accountNumber != null) {
      yield r'account_number';
      yield serializers.serialize(
        object.accountNumber,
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
    if (object.openingBalanceDate != null) {
      yield r'opening_balance_date';
      yield serializers.serialize(
        object.openingBalanceDate,
        specifiedType: const FullType.nullable(DateTime),
      );
    }
    if (object.virtualBalance != null) {
      yield r'virtual_balance';
      yield serializers.serialize(
        object.virtualBalance,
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
        specifiedType: const FullType(int),
      );
    }
    if (object.includeNetWorth != null) {
      yield r'include_net_worth';
      yield serializers.serialize(
        object.includeNetWorth,
        specifiedType: const FullType(bool),
      );
    }
    if (object.accountRole != null) {
      yield r'account_role';
      yield serializers.serialize(
        object.accountRole,
        specifiedType: const FullType.nullable(AccountRoleProperty),
      );
    }
    if (object.creditCardType != null) {
      yield r'credit_card_type';
      yield serializers.serialize(
        object.creditCardType,
        specifiedType: const FullType.nullable(CreditCardTypeProperty),
      );
    }
    if (object.monthlyPaymentDate != null) {
      yield r'monthly_payment_date';
      yield serializers.serialize(
        object.monthlyPaymentDate,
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
    if (object.notes != null) {
      yield r'notes';
      yield serializers.serialize(
        object.notes,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.latitude != null) {
      yield r'latitude';
      yield serializers.serialize(
        object.latitude,
        specifiedType: const FullType.nullable(double),
      );
    }
    if (object.longitude != null) {
      yield r'longitude';
      yield serializers.serialize(
        object.longitude,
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
  }

  @override
  Object serialize(
    Serializers serializers,
    AccountStore object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required AccountStoreBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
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
        case r'account_number':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.accountNumber = valueDes;
          break;
        case r'opening_balance':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.openingBalance = valueDes;
          break;
        case r'opening_balance_date':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DateTime),
          ) as DateTime?;
          if (valueDes == null) continue;
          result.openingBalanceDate = valueDes;
          break;
        case r'virtual_balance':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.virtualBalance = valueDes;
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
        case r'include_net_worth':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.includeNetWorth = valueDes;
          break;
        case r'account_role':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(AccountRoleProperty),
          ) as AccountRoleProperty?;
          if (valueDes == null) continue;
          result.accountRole = valueDes;
          break;
        case r'credit_card_type':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(CreditCardTypeProperty),
          ) as CreditCardTypeProperty?;
          if (valueDes == null) continue;
          result.creditCardType = valueDes;
          break;
        case r'monthly_payment_date':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DateTime),
          ) as DateTime?;
          if (valueDes == null) continue;
          result.monthlyPaymentDate = valueDes;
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
        case r'notes':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.notes = valueDes;
          break;
        case r'latitude':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(double),
          ) as double?;
          if (valueDes == null) continue;
          result.latitude = valueDes;
          break;
        case r'longitude':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(double),
          ) as double?;
          if (valueDes == null) continue;
          result.longitude = valueDes;
          break;
        case r'zoom_level':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.zoomLevel = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  AccountStore deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = AccountStoreBuilder();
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

