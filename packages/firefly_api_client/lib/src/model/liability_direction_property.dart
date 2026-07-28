//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'liability_direction_property.g.dart';

class LiabilityDirectionProperty extends EnumClass {

  /// 'credit' indicates somebody owes you the liability. 'debit' Indicates you owe this debt yourself. Works only for liabilities.
  @BuiltValueEnumConst(wireName: r'credit')
  static const LiabilityDirectionProperty credit = _$credit;
  /// 'credit' indicates somebody owes you the liability. 'debit' Indicates you owe this debt yourself. Works only for liabilities.
  @BuiltValueEnumConst(wireName: r'debit')
  static const LiabilityDirectionProperty debit = _$debit;

  static Serializer<LiabilityDirectionProperty> get serializer => _$liabilityDirectionPropertySerializer;

  const LiabilityDirectionProperty._(String name): super(name);

  static BuiltSet<LiabilityDirectionProperty> get values => _$values;
  static LiabilityDirectionProperty valueOf(String name) => _$valueOf(name);
}

/// Optionally, enum_class can generate a mixin to go with your enum for use
/// with Angular. It exposes your enum constants as getters. So, if you mix it
/// in to your Dart component class, the values become available to the
/// corresponding Angular template.
///
/// Trigger mixin generation by writing a line like this one next to your enum.
abstract class LiabilityDirectionPropertyMixin = Object with _$LiabilityDirectionPropertyMixin;

