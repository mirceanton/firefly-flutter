//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'user_role_property.g.dart';

class UserRoleProperty extends EnumClass {

  /// Role for the user. Can be empty or omitted.
  @BuiltValueEnumConst(wireName: r'owner')
  static const UserRoleProperty owner = _$owner;
  /// Role for the user. Can be empty or omitted.
  @BuiltValueEnumConst(wireName: r'demo')
  static const UserRoleProperty demo = _$demo;

  static Serializer<UserRoleProperty> get serializer => _$userRolePropertySerializer;

  const UserRoleProperty._(String name): super(name);

  static BuiltSet<UserRoleProperty> get values => _$values;
  static UserRoleProperty valueOf(String name) => _$valueOf(name);
}

/// Optionally, enum_class can generate a mixin to go with your enum for use
/// with Angular. It exposes your enum constants as getters. So, if you mix it
/// in to your Dart component class, the values become available to the
/// corresponding Angular template.
///
/// Trigger mixin generation by writing a line like this one next to your enum.
abstract class UserRolePropertyMixin = Object with _$UserRolePropertyMixin;

