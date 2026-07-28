// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_blocked_code_property.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const UserBlockedCodeProperty _$emailChanged =
    const UserBlockedCodeProperty._('emailChanged');

UserBlockedCodeProperty _$valueOf(String name) {
  switch (name) {
    case 'emailChanged':
      return _$emailChanged;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<UserBlockedCodeProperty> _$values =
    BuiltSet<UserBlockedCodeProperty>(const <UserBlockedCodeProperty>[
  _$emailChanged,
]);

class _$UserBlockedCodePropertyMeta {
  const _$UserBlockedCodePropertyMeta();
  UserBlockedCodeProperty get emailChanged => _$emailChanged;
  UserBlockedCodeProperty valueOf(String name) => _$valueOf(name);
  BuiltSet<UserBlockedCodeProperty> get values => _$values;
}

abstract class _$UserBlockedCodePropertyMixin {
  // ignore: non_constant_identifier_names
  _$UserBlockedCodePropertyMeta get UserBlockedCodeProperty =>
      const _$UserBlockedCodePropertyMeta();
}

Serializer<UserBlockedCodeProperty> _$userBlockedCodePropertySerializer =
    _$UserBlockedCodePropertySerializer();

class _$UserBlockedCodePropertySerializer
    implements PrimitiveSerializer<UserBlockedCodeProperty> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'emailChanged': 'email_changed',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'email_changed': 'emailChanged',
  };

  @override
  final Iterable<Type> types = const <Type>[UserBlockedCodeProperty];
  @override
  final String wireName = 'UserBlockedCodeProperty';

  @override
  Object serialize(Serializers serializers, UserBlockedCodeProperty object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  UserBlockedCodeProperty deserialize(
          Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      UserBlockedCodeProperty.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
