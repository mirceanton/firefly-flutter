// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auto_budget_type.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const AutoBudgetType _$reset = const AutoBudgetType._('reset');
const AutoBudgetType _$rollover = const AutoBudgetType._('rollover');
const AutoBudgetType _$none = const AutoBudgetType._('none');

AutoBudgetType _$valueOf(String name) {
  switch (name) {
    case 'reset':
      return _$reset;
    case 'rollover':
      return _$rollover;
    case 'none':
      return _$none;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<AutoBudgetType> _$values =
    BuiltSet<AutoBudgetType>(const <AutoBudgetType>[
  _$reset,
  _$rollover,
  _$none,
]);

class _$AutoBudgetTypeMeta {
  const _$AutoBudgetTypeMeta();
  AutoBudgetType get reset => _$reset;
  AutoBudgetType get rollover => _$rollover;
  AutoBudgetType get none => _$none;
  AutoBudgetType valueOf(String name) => _$valueOf(name);
  BuiltSet<AutoBudgetType> get values => _$values;
}

abstract class _$AutoBudgetTypeMixin {
  // ignore: non_constant_identifier_names
  _$AutoBudgetTypeMeta get AutoBudgetType => const _$AutoBudgetTypeMeta();
}

Serializer<AutoBudgetType> _$autoBudgetTypeSerializer =
    _$AutoBudgetTypeSerializer();

class _$AutoBudgetTypeSerializer
    implements PrimitiveSerializer<AutoBudgetType> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'reset': 'reset',
    'rollover': 'rollover',
    'none': 'none',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'reset': 'reset',
    'rollover': 'rollover',
    'none': 'none',
  };

  @override
  final Iterable<Type> types = const <Type>[AutoBudgetType];
  @override
  final String wireName = 'AutoBudgetType';

  @override
  Object serialize(Serializers serializers, AutoBudgetType object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  AutoBudgetType deserialize(Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      AutoBudgetType.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
