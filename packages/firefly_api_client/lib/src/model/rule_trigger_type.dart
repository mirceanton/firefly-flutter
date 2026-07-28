//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'rule_trigger_type.g.dart';

class RuleTriggerType extends EnumClass {

  /// Which action is necessary for the rule to fire? Use either store-journal, update-journal or manual-activation.
  @BuiltValueEnumConst(wireName: r'store-journal')
  static const RuleTriggerType storeJournal = _$storeJournal;
  /// Which action is necessary for the rule to fire? Use either store-journal, update-journal or manual-activation.
  @BuiltValueEnumConst(wireName: r'update-journal')
  static const RuleTriggerType updateJournal = _$updateJournal;
  /// Which action is necessary for the rule to fire? Use either store-journal, update-journal or manual-activation.
  @BuiltValueEnumConst(wireName: r'manual-activation')
  static const RuleTriggerType manualActivation = _$manualActivation;

  static Serializer<RuleTriggerType> get serializer => _$ruleTriggerTypeSerializer;

  const RuleTriggerType._(String name): super(name);

  static BuiltSet<RuleTriggerType> get values => _$values;
  static RuleTriggerType valueOf(String name) => _$valueOf(name);
}

/// Optionally, enum_class can generate a mixin to go with your enum for use
/// with Angular. It exposes your enum constants as getters. So, if you mix it
/// in to your Dart component class, the values become available to the
/// corresponding Angular template.
///
/// Trigger mixin generation by writing a line like this one next to your enum.
abstract class RuleTriggerTypeMixin = Object with _$RuleTriggerTypeMixin;

