// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'recurrence_repetition_type.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const RecurrenceRepetitionType _$daily =
    const RecurrenceRepetitionType._('daily');
const RecurrenceRepetitionType _$weekly =
    const RecurrenceRepetitionType._('weekly');
const RecurrenceRepetitionType _$ndom =
    const RecurrenceRepetitionType._('ndom');
const RecurrenceRepetitionType _$monthly =
    const RecurrenceRepetitionType._('monthly');
const RecurrenceRepetitionType _$yearly =
    const RecurrenceRepetitionType._('yearly');

RecurrenceRepetitionType _$valueOf(String name) {
  switch (name) {
    case 'daily':
      return _$daily;
    case 'weekly':
      return _$weekly;
    case 'ndom':
      return _$ndom;
    case 'monthly':
      return _$monthly;
    case 'yearly':
      return _$yearly;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<RecurrenceRepetitionType> _$values =
    BuiltSet<RecurrenceRepetitionType>(const <RecurrenceRepetitionType>[
  _$daily,
  _$weekly,
  _$ndom,
  _$monthly,
  _$yearly,
]);

class _$RecurrenceRepetitionTypeMeta {
  const _$RecurrenceRepetitionTypeMeta();
  RecurrenceRepetitionType get daily => _$daily;
  RecurrenceRepetitionType get weekly => _$weekly;
  RecurrenceRepetitionType get ndom => _$ndom;
  RecurrenceRepetitionType get monthly => _$monthly;
  RecurrenceRepetitionType get yearly => _$yearly;
  RecurrenceRepetitionType valueOf(String name) => _$valueOf(name);
  BuiltSet<RecurrenceRepetitionType> get values => _$values;
}

abstract class _$RecurrenceRepetitionTypeMixin {
  // ignore: non_constant_identifier_names
  _$RecurrenceRepetitionTypeMeta get RecurrenceRepetitionType =>
      const _$RecurrenceRepetitionTypeMeta();
}

Serializer<RecurrenceRepetitionType> _$recurrenceRepetitionTypeSerializer =
    _$RecurrenceRepetitionTypeSerializer();

class _$RecurrenceRepetitionTypeSerializer
    implements PrimitiveSerializer<RecurrenceRepetitionType> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'daily': 'daily',
    'weekly': 'weekly',
    'ndom': 'ndom',
    'monthly': 'monthly',
    'yearly': 'yearly',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'daily': 'daily',
    'weekly': 'weekly',
    'ndom': 'ndom',
    'monthly': 'monthly',
    'yearly': 'yearly',
  };

  @override
  final Iterable<Type> types = const <Type>[RecurrenceRepetitionType];
  @override
  final String wireName = 'RecurrenceRepetitionType';

  @override
  Object serialize(Serializers serializers, RecurrenceRepetitionType object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  RecurrenceRepetitionType deserialize(
          Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      RecurrenceRepetitionType.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
