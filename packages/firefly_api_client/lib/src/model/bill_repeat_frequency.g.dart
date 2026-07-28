// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bill_repeat_frequency.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const BillRepeatFrequency _$weekly = const BillRepeatFrequency._('weekly');
const BillRepeatFrequency _$monthly = const BillRepeatFrequency._('monthly');
const BillRepeatFrequency _$quarterly =
    const BillRepeatFrequency._('quarterly');
const BillRepeatFrequency _$halfYear = const BillRepeatFrequency._('halfYear');
const BillRepeatFrequency _$yearly = const BillRepeatFrequency._('yearly');

BillRepeatFrequency _$valueOf(String name) {
  switch (name) {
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

final BuiltSet<BillRepeatFrequency> _$values =
    BuiltSet<BillRepeatFrequency>(const <BillRepeatFrequency>[
  _$weekly,
  _$monthly,
  _$quarterly,
  _$halfYear,
  _$yearly,
]);

class _$BillRepeatFrequencyMeta {
  const _$BillRepeatFrequencyMeta();
  BillRepeatFrequency get weekly => _$weekly;
  BillRepeatFrequency get monthly => _$monthly;
  BillRepeatFrequency get quarterly => _$quarterly;
  BillRepeatFrequency get halfYear => _$halfYear;
  BillRepeatFrequency get yearly => _$yearly;
  BillRepeatFrequency valueOf(String name) => _$valueOf(name);
  BuiltSet<BillRepeatFrequency> get values => _$values;
}

abstract class _$BillRepeatFrequencyMixin {
  // ignore: non_constant_identifier_names
  _$BillRepeatFrequencyMeta get BillRepeatFrequency =>
      const _$BillRepeatFrequencyMeta();
}

Serializer<BillRepeatFrequency> _$billRepeatFrequencySerializer =
    _$BillRepeatFrequencySerializer();

class _$BillRepeatFrequencySerializer
    implements PrimitiveSerializer<BillRepeatFrequency> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'weekly': 'weekly',
    'monthly': 'monthly',
    'quarterly': 'quarterly',
    'halfYear': 'half-year',
    'yearly': 'yearly',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'weekly': 'weekly',
    'monthly': 'monthly',
    'quarterly': 'quarterly',
    'half-year': 'halfYear',
    'yearly': 'yearly',
  };

  @override
  final Iterable<Type> types = const <Type>[BillRepeatFrequency];
  @override
  final String wireName = 'BillRepeatFrequency';

  @override
  Object serialize(Serializers serializers, BillRepeatFrequency object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  BillRepeatFrequency deserialize(Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      BillRepeatFrequency.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
