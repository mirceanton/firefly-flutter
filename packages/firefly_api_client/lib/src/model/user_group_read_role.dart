//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'user_group_read_role.g.dart';

class UserGroupReadRole extends EnumClass {

  /// The possible roles of the user in this user group are documented here: https://docs.firefly-iii.org/references/firefly-iii/api/ 
  @BuiltValueEnumConst(wireName: r'ro')
  static const UserGroupReadRole ro = _$ro;
  /// The possible roles of the user in this user group are documented here: https://docs.firefly-iii.org/references/firefly-iii/api/ 
  @BuiltValueEnumConst(wireName: r'mng_trx')
  static const UserGroupReadRole mngTrx = _$mngTrx;
  /// The possible roles of the user in this user group are documented here: https://docs.firefly-iii.org/references/firefly-iii/api/ 
  @BuiltValueEnumConst(wireName: r'mng_meta')
  static const UserGroupReadRole mngMeta = _$mngMeta;
  /// The possible roles of the user in this user group are documented here: https://docs.firefly-iii.org/references/firefly-iii/api/ 
  @BuiltValueEnumConst(wireName: r'read_budgets')
  static const UserGroupReadRole readBudgets = _$readBudgets;
  /// The possible roles of the user in this user group are documented here: https://docs.firefly-iii.org/references/firefly-iii/api/ 
  @BuiltValueEnumConst(wireName: r'read_piggies')
  static const UserGroupReadRole readPiggies = _$readPiggies;
  /// The possible roles of the user in this user group are documented here: https://docs.firefly-iii.org/references/firefly-iii/api/ 
  @BuiltValueEnumConst(wireName: r'read_subscriptions')
  static const UserGroupReadRole readSubscriptions = _$readSubscriptions;
  /// The possible roles of the user in this user group are documented here: https://docs.firefly-iii.org/references/firefly-iii/api/ 
  @BuiltValueEnumConst(wireName: r'read_rules')
  static const UserGroupReadRole readRules = _$readRules;
  /// The possible roles of the user in this user group are documented here: https://docs.firefly-iii.org/references/firefly-iii/api/ 
  @BuiltValueEnumConst(wireName: r'read_recurring')
  static const UserGroupReadRole readRecurring = _$readRecurring;
  /// The possible roles of the user in this user group are documented here: https://docs.firefly-iii.org/references/firefly-iii/api/ 
  @BuiltValueEnumConst(wireName: r'read_webhooks')
  static const UserGroupReadRole readWebhooks = _$readWebhooks;
  /// The possible roles of the user in this user group are documented here: https://docs.firefly-iii.org/references/firefly-iii/api/ 
  @BuiltValueEnumConst(wireName: r'read_currencies')
  static const UserGroupReadRole readCurrencies = _$readCurrencies;
  /// The possible roles of the user in this user group are documented here: https://docs.firefly-iii.org/references/firefly-iii/api/ 
  @BuiltValueEnumConst(wireName: r'mng_budgets')
  static const UserGroupReadRole mngBudgets = _$mngBudgets;
  /// The possible roles of the user in this user group are documented here: https://docs.firefly-iii.org/references/firefly-iii/api/ 
  @BuiltValueEnumConst(wireName: r'mng_piggies')
  static const UserGroupReadRole mngPiggies = _$mngPiggies;
  /// The possible roles of the user in this user group are documented here: https://docs.firefly-iii.org/references/firefly-iii/api/ 
  @BuiltValueEnumConst(wireName: r'mng_subscriptions')
  static const UserGroupReadRole mngSubscriptions = _$mngSubscriptions;
  /// The possible roles of the user in this user group are documented here: https://docs.firefly-iii.org/references/firefly-iii/api/ 
  @BuiltValueEnumConst(wireName: r'mng_rules')
  static const UserGroupReadRole mngRules = _$mngRules;
  /// The possible roles of the user in this user group are documented here: https://docs.firefly-iii.org/references/firefly-iii/api/ 
  @BuiltValueEnumConst(wireName: r'mng_recurring')
  static const UserGroupReadRole mngRecurring = _$mngRecurring;
  /// The possible roles of the user in this user group are documented here: https://docs.firefly-iii.org/references/firefly-iii/api/ 
  @BuiltValueEnumConst(wireName: r'mng_webhooks')
  static const UserGroupReadRole mngWebhooks = _$mngWebhooks;
  /// The possible roles of the user in this user group are documented here: https://docs.firefly-iii.org/references/firefly-iii/api/ 
  @BuiltValueEnumConst(wireName: r'mng_currencies')
  static const UserGroupReadRole mngCurrencies = _$mngCurrencies;
  /// The possible roles of the user in this user group are documented here: https://docs.firefly-iii.org/references/firefly-iii/api/ 
  @BuiltValueEnumConst(wireName: r'view_reports')
  static const UserGroupReadRole viewReports = _$viewReports;
  /// The possible roles of the user in this user group are documented here: https://docs.firefly-iii.org/references/firefly-iii/api/ 
  @BuiltValueEnumConst(wireName: r'view_memberships')
  static const UserGroupReadRole viewMemberships = _$viewMemberships;
  /// The possible roles of the user in this user group are documented here: https://docs.firefly-iii.org/references/firefly-iii/api/ 
  @BuiltValueEnumConst(wireName: r'full')
  static const UserGroupReadRole full = _$full;
  /// The possible roles of the user in this user group are documented here: https://docs.firefly-iii.org/references/firefly-iii/api/ 
  @BuiltValueEnumConst(wireName: r'owner')
  static const UserGroupReadRole owner = _$owner;

  static Serializer<UserGroupReadRole> get serializer => _$userGroupReadRoleSerializer;

  const UserGroupReadRole._(String name): super(name);

  static BuiltSet<UserGroupReadRole> get values => _$values;
  static UserGroupReadRole valueOf(String name) => _$valueOf(name);
}

/// Optionally, enum_class can generate a mixin to go with your enum for use
/// with Angular. It exposes your enum constants as getters. So, if you mix it
/// in to your Dart component class, the values become available to the
/// corresponding Angular template.
///
/// Trigger mixin generation by writing a line like this one next to your enum.
abstract class UserGroupReadRoleMixin = Object with _$UserGroupReadRoleMixin;

