// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'credit_card_type_property.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const CreditCardTypeProperty _$monthlyFull =
    const CreditCardTypeProperty._('monthlyFull');

CreditCardTypeProperty _$valueOf(String name) {
  switch (name) {
    case 'monthlyFull':
      return _$monthlyFull;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<CreditCardTypeProperty> _$values =
    BuiltSet<CreditCardTypeProperty>(const <CreditCardTypeProperty>[
  _$monthlyFull,
]);

class _$CreditCardTypePropertyMeta {
  const _$CreditCardTypePropertyMeta();
  CreditCardTypeProperty get monthlyFull => _$monthlyFull;
  CreditCardTypeProperty valueOf(String name) => _$valueOf(name);
  BuiltSet<CreditCardTypeProperty> get values => _$values;
}

abstract class _$CreditCardTypePropertyMixin {
  // ignore: non_constant_identifier_names
  _$CreditCardTypePropertyMeta get CreditCardTypeProperty =>
      const _$CreditCardTypePropertyMeta();
}

Serializer<CreditCardTypeProperty> _$creditCardTypePropertySerializer =
    _$CreditCardTypePropertySerializer();

class _$CreditCardTypePropertySerializer
    implements PrimitiveSerializer<CreditCardTypeProperty> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'monthlyFull': 'monthlyFull',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'monthlyFull': 'monthlyFull',
  };

  @override
  final Iterable<Type> types = const <Type>[CreditCardTypeProperty];
  @override
  final String wireName = 'CreditCardTypeProperty';

  @override
  Object serialize(Serializers serializers, CreditCardTypeProperty object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  CreditCardTypeProperty deserialize(Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      CreditCardTypeProperty.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
