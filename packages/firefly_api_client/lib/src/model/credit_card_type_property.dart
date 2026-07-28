//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'credit_card_type_property.g.dart';

class CreditCardTypeProperty extends EnumClass {

  /// Mandatory when the account_role is ccAsset. Can only be monthlyFull or null.
  @BuiltValueEnumConst(wireName: r'monthlyFull')
  static const CreditCardTypeProperty monthlyFull = _$monthlyFull;

  static Serializer<CreditCardTypeProperty> get serializer => _$creditCardTypePropertySerializer;

  const CreditCardTypeProperty._(String name): super(name);

  static BuiltSet<CreditCardTypeProperty> get values => _$values;
  static CreditCardTypeProperty valueOf(String name) => _$valueOf(name);
}

/// Optionally, enum_class can generate a mixin to go with your enum for use
/// with Angular. It exposes your enum constants as getters. So, if you mix it
/// in to your Dart component class, the values become available to the
/// corresponding Angular template.
///
/// Trigger mixin generation by writing a line like this one next to your enum.
abstract class CreditCardTypePropertyMixin = Object with _$CreditCardTypePropertyMixin;

