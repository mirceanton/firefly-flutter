// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rule_trigger_type.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const RuleTriggerType _$storeJournal = const RuleTriggerType._('storeJournal');
const RuleTriggerType _$updateJournal =
    const RuleTriggerType._('updateJournal');
const RuleTriggerType _$manualActivation =
    const RuleTriggerType._('manualActivation');

RuleTriggerType _$valueOf(String name) {
  switch (name) {
    case 'storeJournal':
      return _$storeJournal;
    case 'updateJournal':
      return _$updateJournal;
    case 'manualActivation':
      return _$manualActivation;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<RuleTriggerType> _$values =
    BuiltSet<RuleTriggerType>(const <RuleTriggerType>[
  _$storeJournal,
  _$updateJournal,
  _$manualActivation,
]);

class _$RuleTriggerTypeMeta {
  const _$RuleTriggerTypeMeta();
  RuleTriggerType get storeJournal => _$storeJournal;
  RuleTriggerType get updateJournal => _$updateJournal;
  RuleTriggerType get manualActivation => _$manualActivation;
  RuleTriggerType valueOf(String name) => _$valueOf(name);
  BuiltSet<RuleTriggerType> get values => _$values;
}

abstract class _$RuleTriggerTypeMixin {
  // ignore: non_constant_identifier_names
  _$RuleTriggerTypeMeta get RuleTriggerType => const _$RuleTriggerTypeMeta();
}

Serializer<RuleTriggerType> _$ruleTriggerTypeSerializer =
    _$RuleTriggerTypeSerializer();

class _$RuleTriggerTypeSerializer
    implements PrimitiveSerializer<RuleTriggerType> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'storeJournal': 'store-journal',
    'updateJournal': 'update-journal',
    'manualActivation': 'manual-activation',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'store-journal': 'storeJournal',
    'update-journal': 'updateJournal',
    'manual-activation': 'manualActivation',
  };

  @override
  final Iterable<Type> types = const <Type>[RuleTriggerType];
  @override
  final String wireName = 'RuleTriggerType';

  @override
  Object serialize(Serializers serializers, RuleTriggerType object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  RuleTriggerType deserialize(Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      RuleTriggerType.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
