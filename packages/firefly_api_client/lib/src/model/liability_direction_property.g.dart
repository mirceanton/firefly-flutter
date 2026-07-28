// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'liability_direction_property.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const LiabilityDirectionProperty _$credit =
    const LiabilityDirectionProperty._('credit');
const LiabilityDirectionProperty _$debit =
    const LiabilityDirectionProperty._('debit');

LiabilityDirectionProperty _$valueOf(String name) {
  switch (name) {
    case 'credit':
      return _$credit;
    case 'debit':
      return _$debit;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<LiabilityDirectionProperty> _$values =
    BuiltSet<LiabilityDirectionProperty>(const <LiabilityDirectionProperty>[
  _$credit,
  _$debit,
]);

class _$LiabilityDirectionPropertyMeta {
  const _$LiabilityDirectionPropertyMeta();
  LiabilityDirectionProperty get credit => _$credit;
  LiabilityDirectionProperty get debit => _$debit;
  LiabilityDirectionProperty valueOf(String name) => _$valueOf(name);
  BuiltSet<LiabilityDirectionProperty> get values => _$values;
}

abstract class _$LiabilityDirectionPropertyMixin {
  // ignore: non_constant_identifier_names
  _$LiabilityDirectionPropertyMeta get LiabilityDirectionProperty =>
      const _$LiabilityDirectionPropertyMeta();
}

Serializer<LiabilityDirectionProperty> _$liabilityDirectionPropertySerializer =
    _$LiabilityDirectionPropertySerializer();

class _$LiabilityDirectionPropertySerializer
    implements PrimitiveSerializer<LiabilityDirectionProperty> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'credit': 'credit',
    'debit': 'debit',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'credit': 'credit',
    'debit': 'debit',
  };

  @override
  final Iterable<Type> types = const <Type>[LiabilityDirectionProperty];
  @override
  final String wireName = 'LiabilityDirectionProperty';

  @override
  Object serialize(Serializers serializers, LiabilityDirectionProperty object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  LiabilityDirectionProperty deserialize(
          Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      LiabilityDirectionProperty.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
