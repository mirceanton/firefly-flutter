// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'attachable_type.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const AttachableType _$account = const AttachableType._('account');
const AttachableType _$budget = const AttachableType._('budget');
const AttachableType _$bill = const AttachableType._('bill');
const AttachableType _$transactionJournal =
    const AttachableType._('transactionJournal');
const AttachableType _$piggyBank = const AttachableType._('piggyBank');
const AttachableType _$tag = const AttachableType._('tag');
const AttachableType _$category = const AttachableType._('category');

AttachableType _$valueOf(String name) {
  switch (name) {
    case 'account':
      return _$account;
    case 'budget':
      return _$budget;
    case 'bill':
      return _$bill;
    case 'transactionJournal':
      return _$transactionJournal;
    case 'piggyBank':
      return _$piggyBank;
    case 'tag':
      return _$tag;
    case 'category':
      return _$category;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<AttachableType> _$values =
    BuiltSet<AttachableType>(const <AttachableType>[
  _$account,
  _$budget,
  _$bill,
  _$transactionJournal,
  _$piggyBank,
  _$tag,
  _$category,
]);

class _$AttachableTypeMeta {
  const _$AttachableTypeMeta();
  AttachableType get account => _$account;
  AttachableType get budget => _$budget;
  AttachableType get bill => _$bill;
  AttachableType get transactionJournal => _$transactionJournal;
  AttachableType get piggyBank => _$piggyBank;
  AttachableType get tag => _$tag;
  AttachableType get category => _$category;
  AttachableType valueOf(String name) => _$valueOf(name);
  BuiltSet<AttachableType> get values => _$values;
}

abstract class _$AttachableTypeMixin {
  // ignore: non_constant_identifier_names
  _$AttachableTypeMeta get AttachableType => const _$AttachableTypeMeta();
}

Serializer<AttachableType> _$attachableTypeSerializer =
    _$AttachableTypeSerializer();

class _$AttachableTypeSerializer
    implements PrimitiveSerializer<AttachableType> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'account': 'Account',
    'budget': 'Budget',
    'bill': 'Bill',
    'transactionJournal': 'TransactionJournal',
    'piggyBank': 'PiggyBank',
    'tag': 'Tag',
    'category': 'Category',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'Account': 'account',
    'Budget': 'budget',
    'Bill': 'bill',
    'TransactionJournal': 'transactionJournal',
    'PiggyBank': 'piggyBank',
    'Tag': 'tag',
    'Category': 'category',
  };

  @override
  final Iterable<Type> types = const <Type>[AttachableType];
  @override
  final String wireName = 'AttachableType';

  @override
  Object serialize(Serializers serializers, AttachableType object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  AttachableType deserialize(Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      AttachableType.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
