// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'interest_period_property.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const InterestPeriodProperty _$daily = const InterestPeriodProperty._('daily');
const InterestPeriodProperty _$weekly =
    const InterestPeriodProperty._('weekly');
const InterestPeriodProperty _$monthly =
    const InterestPeriodProperty._('monthly');
const InterestPeriodProperty _$quarterly =
    const InterestPeriodProperty._('quarterly');
const InterestPeriodProperty _$halfYear =
    const InterestPeriodProperty._('halfYear');
const InterestPeriodProperty _$yearly =
    const InterestPeriodProperty._('yearly');

InterestPeriodProperty _$valueOf(String name) {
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

final BuiltSet<InterestPeriodProperty> _$values =
    BuiltSet<InterestPeriodProperty>(const <InterestPeriodProperty>[
  _$daily,
  _$weekly,
  _$monthly,
  _$quarterly,
  _$halfYear,
  _$yearly,
]);

class _$InterestPeriodPropertyMeta {
  const _$InterestPeriodPropertyMeta();
  InterestPeriodProperty get daily => _$daily;
  InterestPeriodProperty get weekly => _$weekly;
  InterestPeriodProperty get monthly => _$monthly;
  InterestPeriodProperty get quarterly => _$quarterly;
  InterestPeriodProperty get halfYear => _$halfYear;
  InterestPeriodProperty get yearly => _$yearly;
  InterestPeriodProperty valueOf(String name) => _$valueOf(name);
  BuiltSet<InterestPeriodProperty> get values => _$values;
}

abstract class _$InterestPeriodPropertyMixin {
  // ignore: non_constant_identifier_names
  _$InterestPeriodPropertyMeta get InterestPeriodProperty =>
      const _$InterestPeriodPropertyMeta();
}

Serializer<InterestPeriodProperty> _$interestPeriodPropertySerializer =
    _$InterestPeriodPropertySerializer();

class _$InterestPeriodPropertySerializer
    implements PrimitiveSerializer<InterestPeriodProperty> {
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
  final Iterable<Type> types = const <Type>[InterestPeriodProperty];
  @override
  final String wireName = 'InterestPeriodProperty';

  @override
  Object serialize(Serializers serializers, InterestPeriodProperty object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  InterestPeriodProperty deserialize(Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      InterestPeriodProperty.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
