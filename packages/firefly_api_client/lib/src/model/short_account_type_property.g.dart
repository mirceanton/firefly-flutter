// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'short_account_type_property.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const ShortAccountTypeProperty _$asset =
    const ShortAccountTypeProperty._('asset');
const ShortAccountTypeProperty _$expense =
    const ShortAccountTypeProperty._('expense');
const ShortAccountTypeProperty _$import_ =
    const ShortAccountTypeProperty._('import_');
const ShortAccountTypeProperty _$revenue =
    const ShortAccountTypeProperty._('revenue');
const ShortAccountTypeProperty _$cash =
    const ShortAccountTypeProperty._('cash');
const ShortAccountTypeProperty _$liability =
    const ShortAccountTypeProperty._('liability');
const ShortAccountTypeProperty _$liabilities =
    const ShortAccountTypeProperty._('liabilities');
const ShortAccountTypeProperty _$initialBalance =
    const ShortAccountTypeProperty._('initialBalance');
const ShortAccountTypeProperty _$reconciliation =
    const ShortAccountTypeProperty._('reconciliation');

ShortAccountTypeProperty _$valueOf(String name) {
  switch (name) {
    case 'asset':
      return _$asset;
    case 'expense':
      return _$expense;
    case 'import_':
      return _$import_;
    case 'revenue':
      return _$revenue;
    case 'cash':
      return _$cash;
    case 'liability':
      return _$liability;
    case 'liabilities':
      return _$liabilities;
    case 'initialBalance':
      return _$initialBalance;
    case 'reconciliation':
      return _$reconciliation;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<ShortAccountTypeProperty> _$values =
    BuiltSet<ShortAccountTypeProperty>(const <ShortAccountTypeProperty>[
  _$asset,
  _$expense,
  _$import_,
  _$revenue,
  _$cash,
  _$liability,
  _$liabilities,
  _$initialBalance,
  _$reconciliation,
]);

class _$ShortAccountTypePropertyMeta {
  const _$ShortAccountTypePropertyMeta();
  ShortAccountTypeProperty get asset => _$asset;
  ShortAccountTypeProperty get expense => _$expense;
  ShortAccountTypeProperty get import_ => _$import_;
  ShortAccountTypeProperty get revenue => _$revenue;
  ShortAccountTypeProperty get cash => _$cash;
  ShortAccountTypeProperty get liability => _$liability;
  ShortAccountTypeProperty get liabilities => _$liabilities;
  ShortAccountTypeProperty get initialBalance => _$initialBalance;
  ShortAccountTypeProperty get reconciliation => _$reconciliation;
  ShortAccountTypeProperty valueOf(String name) => _$valueOf(name);
  BuiltSet<ShortAccountTypeProperty> get values => _$values;
}

abstract class _$ShortAccountTypePropertyMixin {
  // ignore: non_constant_identifier_names
  _$ShortAccountTypePropertyMeta get ShortAccountTypeProperty =>
      const _$ShortAccountTypePropertyMeta();
}

Serializer<ShortAccountTypeProperty> _$shortAccountTypePropertySerializer =
    _$ShortAccountTypePropertySerializer();

class _$ShortAccountTypePropertySerializer
    implements PrimitiveSerializer<ShortAccountTypeProperty> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'asset': 'asset',
    'expense': 'expense',
    'import_': 'import',
    'revenue': 'revenue',
    'cash': 'cash',
    'liability': 'liability',
    'liabilities': 'liabilities',
    'initialBalance': 'initial-balance',
    'reconciliation': 'reconciliation',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'asset': 'asset',
    'expense': 'expense',
    'import': 'import_',
    'revenue': 'revenue',
    'cash': 'cash',
    'liability': 'liability',
    'liabilities': 'liabilities',
    'initial-balance': 'initialBalance',
    'reconciliation': 'reconciliation',
  };

  @override
  final Iterable<Type> types = const <Type>[ShortAccountTypeProperty];
  @override
  final String wireName = 'ShortAccountTypeProperty';

  @override
  Object serialize(Serializers serializers, ShortAccountTypeProperty object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  ShortAccountTypeProperty deserialize(
          Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      ShortAccountTypeProperty.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
