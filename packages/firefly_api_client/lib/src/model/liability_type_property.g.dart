// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'liability_type_property.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const LiabilityTypeProperty _$loan = const LiabilityTypeProperty._('loan');
const LiabilityTypeProperty _$debt = const LiabilityTypeProperty._('debt');
const LiabilityTypeProperty _$mortgage =
    const LiabilityTypeProperty._('mortgage');

LiabilityTypeProperty _$valueOf(String name) {
  switch (name) {
    case 'loan':
      return _$loan;
    case 'debt':
      return _$debt;
    case 'mortgage':
      return _$mortgage;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<LiabilityTypeProperty> _$values =
    BuiltSet<LiabilityTypeProperty>(const <LiabilityTypeProperty>[
  _$loan,
  _$debt,
  _$mortgage,
]);

class _$LiabilityTypePropertyMeta {
  const _$LiabilityTypePropertyMeta();
  LiabilityTypeProperty get loan => _$loan;
  LiabilityTypeProperty get debt => _$debt;
  LiabilityTypeProperty get mortgage => _$mortgage;
  LiabilityTypeProperty valueOf(String name) => _$valueOf(name);
  BuiltSet<LiabilityTypeProperty> get values => _$values;
}

abstract class _$LiabilityTypePropertyMixin {
  // ignore: non_constant_identifier_names
  _$LiabilityTypePropertyMeta get LiabilityTypeProperty =>
      const _$LiabilityTypePropertyMeta();
}

Serializer<LiabilityTypeProperty> _$liabilityTypePropertySerializer =
    _$LiabilityTypePropertySerializer();

class _$LiabilityTypePropertySerializer
    implements PrimitiveSerializer<LiabilityTypeProperty> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'loan': 'loan',
    'debt': 'debt',
    'mortgage': 'mortgage',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'loan': 'loan',
    'debt': 'debt',
    'mortgage': 'mortgage',
  };

  @override
  final Iterable<Type> types = const <Type>[LiabilityTypeProperty];
  @override
  final String wireName = 'LiabilityTypeProperty';

  @override
  Object serialize(Serializers serializers, LiabilityTypeProperty object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  LiabilityTypeProperty deserialize(Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      LiabilityTypeProperty.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
