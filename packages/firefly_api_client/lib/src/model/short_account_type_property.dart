//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'short_account_type_property.g.dart';

class ShortAccountTypeProperty extends EnumClass {

  /// Can only be one one these account types. import, initial-balance and reconciliation cannot be set manually.
  @BuiltValueEnumConst(wireName: r'asset')
  static const ShortAccountTypeProperty asset = _$asset;
  /// Can only be one one these account types. import, initial-balance and reconciliation cannot be set manually.
  @BuiltValueEnumConst(wireName: r'expense')
  static const ShortAccountTypeProperty expense = _$expense;
  /// Can only be one one these account types. import, initial-balance and reconciliation cannot be set manually.
  @BuiltValueEnumConst(wireName: r'import')
  static const ShortAccountTypeProperty import_ = _$import_;
  /// Can only be one one these account types. import, initial-balance and reconciliation cannot be set manually.
  @BuiltValueEnumConst(wireName: r'revenue')
  static const ShortAccountTypeProperty revenue = _$revenue;
  /// Can only be one one these account types. import, initial-balance and reconciliation cannot be set manually.
  @BuiltValueEnumConst(wireName: r'cash')
  static const ShortAccountTypeProperty cash = _$cash;
  /// Can only be one one these account types. import, initial-balance and reconciliation cannot be set manually.
  @BuiltValueEnumConst(wireName: r'liability')
  static const ShortAccountTypeProperty liability = _$liability;
  /// Can only be one one these account types. import, initial-balance and reconciliation cannot be set manually.
  @BuiltValueEnumConst(wireName: r'liabilities')
  static const ShortAccountTypeProperty liabilities = _$liabilities;
  /// Can only be one one these account types. import, initial-balance and reconciliation cannot be set manually.
  @BuiltValueEnumConst(wireName: r'initial-balance')
  static const ShortAccountTypeProperty initialBalance = _$initialBalance;
  /// Can only be one one these account types. import, initial-balance and reconciliation cannot be set manually.
  @BuiltValueEnumConst(wireName: r'reconciliation')
  static const ShortAccountTypeProperty reconciliation = _$reconciliation;

  static Serializer<ShortAccountTypeProperty> get serializer => _$shortAccountTypePropertySerializer;

  const ShortAccountTypeProperty._(String name): super(name);

  static BuiltSet<ShortAccountTypeProperty> get values => _$values;
  static ShortAccountTypeProperty valueOf(String name) => _$valueOf(name);
}

/// Optionally, enum_class can generate a mixin to go with your enum for use
/// with Angular. It exposes your enum constants as getters. So, if you mix it
/// in to your Dart component class, the values become available to the
/// corresponding Angular template.
///
/// Trigger mixin generation by writing a line like this one next to your enum.
abstract class ShortAccountTypePropertyMixin = Object with _$ShortAccountTypePropertyMixin;

