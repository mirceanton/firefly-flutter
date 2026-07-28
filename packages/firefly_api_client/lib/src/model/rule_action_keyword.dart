//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'rule_action_keyword.g.dart';

class RuleActionKeyword extends EnumClass {

  /// The type of thing this action will do. A limited set is possible.
  @BuiltValueEnumConst(wireName: r'user_action')
  static const RuleActionKeyword userAction = _$userAction;
  /// The type of thing this action will do. A limited set is possible.
  @BuiltValueEnumConst(wireName: r'set_category')
  static const RuleActionKeyword setCategory = _$setCategory;
  /// The type of thing this action will do. A limited set is possible.
  @BuiltValueEnumConst(wireName: r'clear_category')
  static const RuleActionKeyword clearCategory = _$clearCategory;
  /// The type of thing this action will do. A limited set is possible.
  @BuiltValueEnumConst(wireName: r'set_budget')
  static const RuleActionKeyword setBudget = _$setBudget;
  /// The type of thing this action will do. A limited set is possible.
  @BuiltValueEnumConst(wireName: r'clear_budget')
  static const RuleActionKeyword clearBudget = _$clearBudget;
  /// The type of thing this action will do. A limited set is possible.
  @BuiltValueEnumConst(wireName: r'add_tag')
  static const RuleActionKeyword addTag = _$addTag;
  /// The type of thing this action will do. A limited set is possible.
  @BuiltValueEnumConst(wireName: r'remove_tag')
  static const RuleActionKeyword removeTag = _$removeTag;
  /// The type of thing this action will do. A limited set is possible.
  @BuiltValueEnumConst(wireName: r'remove_all_tags')
  static const RuleActionKeyword removeAllTags = _$removeAllTags;
  /// The type of thing this action will do. A limited set is possible.
  @BuiltValueEnumConst(wireName: r'set_description')
  static const RuleActionKeyword setDescription = _$setDescription;
  /// The type of thing this action will do. A limited set is possible.
  @BuiltValueEnumConst(wireName: r'append_description')
  static const RuleActionKeyword appendDescription = _$appendDescription;
  /// The type of thing this action will do. A limited set is possible.
  @BuiltValueEnumConst(wireName: r'prepend_description')
  static const RuleActionKeyword prependDescription = _$prependDescription;
  /// The type of thing this action will do. A limited set is possible.
  @BuiltValueEnumConst(wireName: r'set_source_account')
  static const RuleActionKeyword setSourceAccount = _$setSourceAccount;
  /// The type of thing this action will do. A limited set is possible.
  @BuiltValueEnumConst(wireName: r'set_destination_account')
  static const RuleActionKeyword setDestinationAccount = _$setDestinationAccount;
  /// The type of thing this action will do. A limited set is possible.
  @BuiltValueEnumConst(wireName: r'set_notes')
  static const RuleActionKeyword setNotes = _$setNotes;
  /// The type of thing this action will do. A limited set is possible.
  @BuiltValueEnumConst(wireName: r'append_notes')
  static const RuleActionKeyword appendNotes = _$appendNotes;
  /// The type of thing this action will do. A limited set is possible.
  @BuiltValueEnumConst(wireName: r'prepend_notes')
  static const RuleActionKeyword prependNotes = _$prependNotes;
  /// The type of thing this action will do. A limited set is possible.
  @BuiltValueEnumConst(wireName: r'clear_notes')
  static const RuleActionKeyword clearNotes = _$clearNotes;
  /// The type of thing this action will do. A limited set is possible.
  @BuiltValueEnumConst(wireName: r'link_to_bill')
  static const RuleActionKeyword linkToBill = _$linkToBill;
  /// The type of thing this action will do. A limited set is possible.
  @BuiltValueEnumConst(wireName: r'convert_withdrawal')
  static const RuleActionKeyword convertWithdrawal = _$convertWithdrawal;
  /// The type of thing this action will do. A limited set is possible.
  @BuiltValueEnumConst(wireName: r'convert_deposit')
  static const RuleActionKeyword convertDeposit = _$convertDeposit;
  /// The type of thing this action will do. A limited set is possible.
  @BuiltValueEnumConst(wireName: r'convert_transfer')
  static const RuleActionKeyword convertTransfer = _$convertTransfer;
  /// The type of thing this action will do. A limited set is possible.
  @BuiltValueEnumConst(wireName: r'delete_transaction')
  static const RuleActionKeyword deleteTransaction = _$deleteTransaction;

  static Serializer<RuleActionKeyword> get serializer => _$ruleActionKeywordSerializer;

  const RuleActionKeyword._(String name): super(name);

  static BuiltSet<RuleActionKeyword> get values => _$values;
  static RuleActionKeyword valueOf(String name) => _$valueOf(name);
}

/// Optionally, enum_class can generate a mixin to go with your enum for use
/// with Angular. It exposes your enum constants as getters. So, if you mix it
/// in to your Dart component class, the values become available to the
/// corresponding Angular template.
///
/// Trigger mixin generation by writing a line like this one next to your enum.
abstract class RuleActionKeywordMixin = Object with _$RuleActionKeywordMixin;

