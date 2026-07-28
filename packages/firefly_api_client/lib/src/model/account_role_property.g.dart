// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'account_role_property.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const AccountRoleProperty _$defaultAsset =
    const AccountRoleProperty._('defaultAsset');
const AccountRoleProperty _$sharedAsset =
    const AccountRoleProperty._('sharedAsset');
const AccountRoleProperty _$savingAsset =
    const AccountRoleProperty._('savingAsset');
const AccountRoleProperty _$ccAsset = const AccountRoleProperty._('ccAsset');
const AccountRoleProperty _$cashWalletAsset =
    const AccountRoleProperty._('cashWalletAsset');

AccountRoleProperty _$valueOf(String name) {
  switch (name) {
    case 'defaultAsset':
      return _$defaultAsset;
    case 'sharedAsset':
      return _$sharedAsset;
    case 'savingAsset':
      return _$savingAsset;
    case 'ccAsset':
      return _$ccAsset;
    case 'cashWalletAsset':
      return _$cashWalletAsset;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<AccountRoleProperty> _$values =
    BuiltSet<AccountRoleProperty>(const <AccountRoleProperty>[
  _$defaultAsset,
  _$sharedAsset,
  _$savingAsset,
  _$ccAsset,
  _$cashWalletAsset,
]);

class _$AccountRolePropertyMeta {
  const _$AccountRolePropertyMeta();
  AccountRoleProperty get defaultAsset => _$defaultAsset;
  AccountRoleProperty get sharedAsset => _$sharedAsset;
  AccountRoleProperty get savingAsset => _$savingAsset;
  AccountRoleProperty get ccAsset => _$ccAsset;
  AccountRoleProperty get cashWalletAsset => _$cashWalletAsset;
  AccountRoleProperty valueOf(String name) => _$valueOf(name);
  BuiltSet<AccountRoleProperty> get values => _$values;
}

abstract class _$AccountRolePropertyMixin {
  // ignore: non_constant_identifier_names
  _$AccountRolePropertyMeta get AccountRoleProperty =>
      const _$AccountRolePropertyMeta();
}

Serializer<AccountRoleProperty> _$accountRolePropertySerializer =
    _$AccountRolePropertySerializer();

class _$AccountRolePropertySerializer
    implements PrimitiveSerializer<AccountRoleProperty> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'defaultAsset': 'defaultAsset',
    'sharedAsset': 'sharedAsset',
    'savingAsset': 'savingAsset',
    'ccAsset': 'ccAsset',
    'cashWalletAsset': 'cashWalletAsset',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'defaultAsset': 'defaultAsset',
    'sharedAsset': 'sharedAsset',
    'savingAsset': 'savingAsset',
    'ccAsset': 'ccAsset',
    'cashWalletAsset': 'cashWalletAsset',
  };

  @override
  final Iterable<Type> types = const <Type>[AccountRoleProperty];
  @override
  final String wireName = 'AccountRoleProperty';

  @override
  Object serialize(Serializers serializers, AccountRoleProperty object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  AccountRoleProperty deserialize(Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      AccountRoleProperty.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
