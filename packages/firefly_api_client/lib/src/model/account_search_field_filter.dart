//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'account_search_field_filter.g.dart';

class AccountSearchFieldFilter extends EnumClass {

  @BuiltValueEnumConst(wireName: r'all')
  static const AccountSearchFieldFilter all = _$all;
  @BuiltValueEnumConst(wireName: r'iban')
  static const AccountSearchFieldFilter iban = _$iban;
  // Renamed from `name` (generator default) to avoid colliding with the
  // inherited EnumClass.name instance getter — see scripts/regenerate_api_client.sh.
  @BuiltValueEnumConst(wireName: r'name')
  static const AccountSearchFieldFilter byName = _$name;
  @BuiltValueEnumConst(wireName: r'number')
  static const AccountSearchFieldFilter number = _$number;
  @BuiltValueEnumConst(wireName: r'id')
  static const AccountSearchFieldFilter id = _$id;

  static Serializer<AccountSearchFieldFilter> get serializer => _$accountSearchFieldFilterSerializer;

  const AccountSearchFieldFilter._(String name): super(name);

  static BuiltSet<AccountSearchFieldFilter> get values => _$values;
  static AccountSearchFieldFilter valueOf(String name) => _$valueOf(name);
}

/// Optionally, enum_class can generate a mixin to go with your enum for use
/// with Angular. It exposes your enum constants as getters. So, if you mix it
/// in to your Dart component class, the values become available to the
/// corresponding Angular template.
///
/// Trigger mixin generation by writing a line like this one next to your enum.
abstract class AccountSearchFieldFilterMixin = Object with _$AccountSearchFieldFilterMixin;

