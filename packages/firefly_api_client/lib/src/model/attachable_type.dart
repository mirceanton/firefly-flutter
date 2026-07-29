//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'attachable_type.g.dart';

class AttachableType extends EnumClass {
  /// The object class to which the attachment must be linked.
  @BuiltValueEnumConst(wireName: r'Account')
  static const AttachableType account = _$account;

  /// The object class to which the attachment must be linked.
  @BuiltValueEnumConst(wireName: r'Budget')
  static const AttachableType budget = _$budget;

  /// The object class to which the attachment must be linked.
  @BuiltValueEnumConst(wireName: r'Bill')
  static const AttachableType bill = _$bill;

  /// The object class to which the attachment must be linked.
  @BuiltValueEnumConst(wireName: r'TransactionJournal')
  static const AttachableType transactionJournal = _$transactionJournal;

  /// The object class to which the attachment must be linked.
  @BuiltValueEnumConst(wireName: r'PiggyBank')
  static const AttachableType piggyBank = _$piggyBank;

  /// The object class to which the attachment must be linked.
  @BuiltValueEnumConst(wireName: r'Tag')
  static const AttachableType tag = _$tag;

  /// The object class to which the attachment must be linked.
  ///
  /// Not present in Firefly's published OpenAPI spec's AttachableType enum,
  /// but the live server accepts and round-trips it (verified empirically
  /// against a real instance).
  @BuiltValueEnumConst(wireName: r'Category')
  static const AttachableType category = _$category;

  static Serializer<AttachableType> get serializer =>
      _$attachableTypeSerializer;

  const AttachableType._(String name) : super(name);

  static BuiltSet<AttachableType> get values => _$values;
  static AttachableType valueOf(String name) => _$valueOf(name);
}

/// Optionally, enum_class can generate a mixin to go with your enum for use
/// with Angular. It exposes your enum constants as getters. So, if you mix it
/// in to your Dart component class, the values become available to the
/// corresponding Angular template.
///
/// Trigger mixin generation by writing a line like this one next to your enum.
abstract class AttachableTypeMixin = Object with _$AttachableTypeMixin;
