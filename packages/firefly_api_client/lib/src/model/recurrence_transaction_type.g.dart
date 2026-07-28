// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'recurrence_transaction_type.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const RecurrenceTransactionType _$withdrawal =
    const RecurrenceTransactionType._('withdrawal');
const RecurrenceTransactionType _$transfer =
    const RecurrenceTransactionType._('transfer');
const RecurrenceTransactionType _$deposit =
    const RecurrenceTransactionType._('deposit');

RecurrenceTransactionType _$valueOf(String name) {
  switch (name) {
    case 'withdrawal':
      return _$withdrawal;
    case 'transfer':
      return _$transfer;
    case 'deposit':
      return _$deposit;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<RecurrenceTransactionType> _$values =
    BuiltSet<RecurrenceTransactionType>(const <RecurrenceTransactionType>[
  _$withdrawal,
  _$transfer,
  _$deposit,
]);

class _$RecurrenceTransactionTypeMeta {
  const _$RecurrenceTransactionTypeMeta();
  RecurrenceTransactionType get withdrawal => _$withdrawal;
  RecurrenceTransactionType get transfer => _$transfer;
  RecurrenceTransactionType get deposit => _$deposit;
  RecurrenceTransactionType valueOf(String name) => _$valueOf(name);
  BuiltSet<RecurrenceTransactionType> get values => _$values;
}

abstract class _$RecurrenceTransactionTypeMixin {
  // ignore: non_constant_identifier_names
  _$RecurrenceTransactionTypeMeta get RecurrenceTransactionType =>
      const _$RecurrenceTransactionTypeMeta();
}

Serializer<RecurrenceTransactionType> _$recurrenceTransactionTypeSerializer =
    _$RecurrenceTransactionTypeSerializer();

class _$RecurrenceTransactionTypeSerializer
    implements PrimitiveSerializer<RecurrenceTransactionType> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'withdrawal': 'withdrawal',
    'transfer': 'transfer',
    'deposit': 'deposit',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'withdrawal': 'withdrawal',
    'transfer': 'transfer',
    'deposit': 'deposit',
  };

  @override
  final Iterable<Type> types = const <Type>[RecurrenceTransactionType];
  @override
  final String wireName = 'RecurrenceTransactionType';

  @override
  Object serialize(Serializers serializers, RecurrenceTransactionType object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  RecurrenceTransactionType deserialize(
          Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      RecurrenceTransactionType.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
