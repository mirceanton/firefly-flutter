// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_role_property.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const UserRoleProperty _$owner = const UserRoleProperty._('owner');
const UserRoleProperty _$demo = const UserRoleProperty._('demo');

UserRoleProperty _$valueOf(String name) {
  switch (name) {
    case 'owner':
      return _$owner;
    case 'demo':
      return _$demo;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<UserRoleProperty> _$values =
    BuiltSet<UserRoleProperty>(const <UserRoleProperty>[
  _$owner,
  _$demo,
]);

class _$UserRolePropertyMeta {
  const _$UserRolePropertyMeta();
  UserRoleProperty get owner => _$owner;
  UserRoleProperty get demo => _$demo;
  UserRoleProperty valueOf(String name) => _$valueOf(name);
  BuiltSet<UserRoleProperty> get values => _$values;
}

abstract class _$UserRolePropertyMixin {
  // ignore: non_constant_identifier_names
  _$UserRolePropertyMeta get UserRoleProperty => const _$UserRolePropertyMeta();
}

Serializer<UserRoleProperty> _$userRolePropertySerializer =
    _$UserRolePropertySerializer();

class _$UserRolePropertySerializer
    implements PrimitiveSerializer<UserRoleProperty> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'owner': 'owner',
    'demo': 'demo',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'owner': 'owner',
    'demo': 'demo',
  };

  @override
  final Iterable<Type> types = const <Type>[UserRoleProperty];
  @override
  final String wireName = 'UserRoleProperty';

  @override
  Object serialize(Serializers serializers, UserRoleProperty object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  UserRoleProperty deserialize(Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      UserRoleProperty.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
