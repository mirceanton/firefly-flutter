//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'recurrence_transaction_type.g.dart';

class RecurrenceTransactionType extends EnumClass {

  @BuiltValueEnumConst(wireName: r'withdrawal')
  static const RecurrenceTransactionType withdrawal = _$withdrawal;
  @BuiltValueEnumConst(wireName: r'transfer')
  static const RecurrenceTransactionType transfer = _$transfer;
  @BuiltValueEnumConst(wireName: r'deposit')
  static const RecurrenceTransactionType deposit = _$deposit;

  static Serializer<RecurrenceTransactionType> get serializer => _$recurrenceTransactionTypeSerializer;

  const RecurrenceTransactionType._(String name): super(name);

  static BuiltSet<RecurrenceTransactionType> get values => _$values;
  static RecurrenceTransactionType valueOf(String name) => _$valueOf(name);
}

/// Optionally, enum_class can generate a mixin to go with your enum for use
/// with Angular. It exposes your enum constants as getters. So, if you mix it
/// in to your Dart component class, the values become available to the
/// corresponding Angular template.
///
/// Trigger mixin generation by writing a line like this one next to your enum.
abstract class RecurrenceTransactionTypeMixin = Object with _$RecurrenceTransactionTypeMixin;

