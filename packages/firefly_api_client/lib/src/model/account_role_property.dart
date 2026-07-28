//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'account_role_property.g.dart';

class AccountRoleProperty extends EnumClass {

  /// Is only mandatory when the type is asset.
  @BuiltValueEnumConst(wireName: r'defaultAsset')
  static const AccountRoleProperty defaultAsset = _$defaultAsset;
  /// Is only mandatory when the type is asset.
  @BuiltValueEnumConst(wireName: r'sharedAsset')
  static const AccountRoleProperty sharedAsset = _$sharedAsset;
  /// Is only mandatory when the type is asset.
  @BuiltValueEnumConst(wireName: r'savingAsset')
  static const AccountRoleProperty savingAsset = _$savingAsset;
  /// Is only mandatory when the type is asset.
  @BuiltValueEnumConst(wireName: r'ccAsset')
  static const AccountRoleProperty ccAsset = _$ccAsset;
  /// Is only mandatory when the type is asset.
  @BuiltValueEnumConst(wireName: r'cashWalletAsset')
  static const AccountRoleProperty cashWalletAsset = _$cashWalletAsset;

  static Serializer<AccountRoleProperty> get serializer => _$accountRolePropertySerializer;

  const AccountRoleProperty._(String name): super(name);

  static BuiltSet<AccountRoleProperty> get values => _$values;
  static AccountRoleProperty valueOf(String name) => _$valueOf(name);
}

/// Optionally, enum_class can generate a mixin to go with your enum for use
/// with Angular. It exposes your enum constants as getters. So, if you mix it
/// in to your Dart component class, the values become available to the
/// corresponding Angular template.
///
/// Trigger mixin generation by writing a line like this one next to your enum.
abstract class AccountRolePropertyMixin = Object with _$AccountRolePropertyMixin;

