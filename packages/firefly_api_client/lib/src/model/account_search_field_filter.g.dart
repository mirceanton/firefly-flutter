// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'account_search_field_filter.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const AccountSearchFieldFilter _$all = const AccountSearchFieldFilter._('all');
const AccountSearchFieldFilter _$iban =
    const AccountSearchFieldFilter._('iban');
const AccountSearchFieldFilter _$name =
    const AccountSearchFieldFilter._('byName');
const AccountSearchFieldFilter _$number =
    const AccountSearchFieldFilter._('number');
const AccountSearchFieldFilter _$id = const AccountSearchFieldFilter._('id');

AccountSearchFieldFilter _$valueOf(String name) {
  switch (name) {
    case 'all':
      return _$all;
    case 'iban':
      return _$iban;
    case 'byName':
      return _$name;
    case 'number':
      return _$number;
    case 'id':
      return _$id;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<AccountSearchFieldFilter> _$values =
    BuiltSet<AccountSearchFieldFilter>(const <AccountSearchFieldFilter>[
  _$all,
  _$iban,
  _$name,
  _$number,
  _$id,
]);

class _$AccountSearchFieldFilterMeta {
  const _$AccountSearchFieldFilterMeta();
  AccountSearchFieldFilter get all => _$all;
  AccountSearchFieldFilter get iban => _$iban;
  AccountSearchFieldFilter get byName => _$name;
  AccountSearchFieldFilter get number => _$number;
  AccountSearchFieldFilter get id => _$id;
  AccountSearchFieldFilter valueOf(String name) => _$valueOf(name);
  BuiltSet<AccountSearchFieldFilter> get values => _$values;
}

abstract class _$AccountSearchFieldFilterMixin {
  // ignore: non_constant_identifier_names
  _$AccountSearchFieldFilterMeta get AccountSearchFieldFilter =>
      const _$AccountSearchFieldFilterMeta();
}

Serializer<AccountSearchFieldFilter> _$accountSearchFieldFilterSerializer =
    _$AccountSearchFieldFilterSerializer();

class _$AccountSearchFieldFilterSerializer
    implements PrimitiveSerializer<AccountSearchFieldFilter> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'all': 'all',
    'iban': 'iban',
    'byName': 'name',
    'number': 'number',
    'id': 'id',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'all': 'all',
    'iban': 'iban',
    'name': 'byName',
    'number': 'number',
    'id': 'id',
  };

  @override
  final Iterable<Type> types = const <Type>[AccountSearchFieldFilter];
  @override
  final String wireName = 'AccountSearchFieldFilter';

  @override
  Object serialize(Serializers serializers, AccountSearchFieldFilter object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  AccountSearchFieldFilter deserialize(
          Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      AccountSearchFieldFilter.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
