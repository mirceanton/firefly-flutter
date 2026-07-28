//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'user_blocked_code_property.g.dart';

class UserBlockedCodeProperty extends EnumClass {

  /// If you say the user must be blocked, this will be the reason code.
  @BuiltValueEnumConst(wireName: r'email_changed')
  static const UserBlockedCodeProperty emailChanged = _$emailChanged;

  static Serializer<UserBlockedCodeProperty> get serializer => _$userBlockedCodePropertySerializer;

  const UserBlockedCodeProperty._(String name): super(name);

  static BuiltSet<UserBlockedCodeProperty> get values => _$values;
  static UserBlockedCodeProperty valueOf(String name) => _$valueOf(name);
}

/// Optionally, enum_class can generate a mixin to go with your enum for use
/// with Angular. It exposes your enum constants as getters. So, if you mix it
/// in to your Dart component class, the values become available to the
/// corresponding Angular template.
///
/// Trigger mixin generation by writing a line like this one next to your enum.
abstract class UserBlockedCodePropertyMixin = Object with _$UserBlockedCodePropertyMixin;

