// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auto_budget_period.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const AutoBudgetPeriod _$daily = const AutoBudgetPeriod._('daily');
const AutoBudgetPeriod _$weekly = const AutoBudgetPeriod._('weekly');
const AutoBudgetPeriod _$monthly = const AutoBudgetPeriod._('monthly');
const AutoBudgetPeriod _$quarterly = const AutoBudgetPeriod._('quarterly');
const AutoBudgetPeriod _$halfYear = const AutoBudgetPeriod._('halfYear');
const AutoBudgetPeriod _$yearly = const AutoBudgetPeriod._('yearly');

AutoBudgetPeriod _$valueOf(String name) {
  switch (name) {
    case 'daily':
      return _$daily;
    case 'weekly':
      return _$weekly;
    case 'monthly':
      return _$monthly;
    case 'quarterly':
      return _$quarterly;
    case 'halfYear':
      return _$halfYear;
    case 'yearly':
      return _$yearly;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<AutoBudgetPeriod> _$values =
    BuiltSet<AutoBudgetPeriod>(const <AutoBudgetPeriod>[
  _$daily,
  _$weekly,
  _$monthly,
  _$quarterly,
  _$halfYear,
  _$yearly,
]);

class _$AutoBudgetPeriodMeta {
  const _$AutoBudgetPeriodMeta();
  AutoBudgetPeriod get daily => _$daily;
  AutoBudgetPeriod get weekly => _$weekly;
  AutoBudgetPeriod get monthly => _$monthly;
  AutoBudgetPeriod get quarterly => _$quarterly;
  AutoBudgetPeriod get halfYear => _$halfYear;
  AutoBudgetPeriod get yearly => _$yearly;
  AutoBudgetPeriod valueOf(String name) => _$valueOf(name);
  BuiltSet<AutoBudgetPeriod> get values => _$values;
}

abstract class _$AutoBudgetPeriodMixin {
  // ignore: non_constant_identifier_names
  _$AutoBudgetPeriodMeta get AutoBudgetPeriod => const _$AutoBudgetPeriodMeta();
}

Serializer<AutoBudgetPeriod> _$autoBudgetPeriodSerializer =
    _$AutoBudgetPeriodSerializer();

class _$AutoBudgetPeriodSerializer
    implements PrimitiveSerializer<AutoBudgetPeriod> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'daily': 'daily',
    'weekly': 'weekly',
    'monthly': 'monthly',
    'quarterly': 'quarterly',
    'halfYear': 'half-year',
    'yearly': 'yearly',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'daily': 'daily',
    'weekly': 'weekly',
    'monthly': 'monthly',
    'quarterly': 'quarterly',
    'half-year': 'halfYear',
    'yearly': 'yearly',
  };

  @override
  final Iterable<Type> types = const <Type>[AutoBudgetPeriod];
  @override
  final String wireName = 'AutoBudgetPeriod';

  @override
  Object serialize(Serializers serializers, AutoBudgetPeriod object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  AutoBudgetPeriod deserialize(Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      AutoBudgetPeriod.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
