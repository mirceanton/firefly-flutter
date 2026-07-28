// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'export_file_filter.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const ExportFileFilter _$csv = const ExportFileFilter._('csv');

ExportFileFilter _$valueOf(String name) {
  switch (name) {
    case 'csv':
      return _$csv;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<ExportFileFilter> _$values =
    BuiltSet<ExportFileFilter>(const <ExportFileFilter>[
  _$csv,
]);

class _$ExportFileFilterMeta {
  const _$ExportFileFilterMeta();
  ExportFileFilter get csv => _$csv;
  ExportFileFilter valueOf(String name) => _$valueOf(name);
  BuiltSet<ExportFileFilter> get values => _$values;
}

abstract class _$ExportFileFilterMixin {
  // ignore: non_constant_identifier_names
  _$ExportFileFilterMeta get ExportFileFilter => const _$ExportFileFilterMeta();
}

Serializer<ExportFileFilter> _$exportFileFilterSerializer =
    _$ExportFileFilterSerializer();

class _$ExportFileFilterSerializer
    implements PrimitiveSerializer<ExportFileFilter> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'csv': 'csv',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'csv': 'csv',
  };

  @override
  final Iterable<Type> types = const <Type>[ExportFileFilter];
  @override
  final String wireName = 'ExportFileFilter';

  @override
  Object serialize(Serializers serializers, ExportFileFilter object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  ExportFileFilter deserialize(Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      ExportFileFilter.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
