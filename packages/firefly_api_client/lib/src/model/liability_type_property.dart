//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'liability_type_property.g.dart';

class LiabilityTypeProperty extends EnumClass {

  /// Mandatory when type is liability. Specifies the exact type.
  @BuiltValueEnumConst(wireName: r'loan')
  static const LiabilityTypeProperty loan = _$loan;
  /// Mandatory when type is liability. Specifies the exact type.
  @BuiltValueEnumConst(wireName: r'debt')
  static const LiabilityTypeProperty debt = _$debt;
  /// Mandatory when type is liability. Specifies the exact type.
  @BuiltValueEnumConst(wireName: r'mortgage')
  static const LiabilityTypeProperty mortgage = _$mortgage;

  static Serializer<LiabilityTypeProperty> get serializer => _$liabilityTypePropertySerializer;

  const LiabilityTypeProperty._(String name): super(name);

  static BuiltSet<LiabilityTypeProperty> get values => _$values;
  static LiabilityTypeProperty valueOf(String name) => _$valueOf(name);
}

/// Optionally, enum_class can generate a mixin to go with your enum for use
/// with Angular. It exposes your enum constants as getters. So, if you mix it
/// in to your Dart component class, the values become available to the
/// corresponding Angular template.
///
/// Trigger mixin generation by writing a line like this one next to your enum.
abstract class LiabilityTypePropertyMixin = Object with _$LiabilityTypePropertyMixin;

