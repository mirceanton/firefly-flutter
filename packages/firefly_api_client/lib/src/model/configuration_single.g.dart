// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'configuration_single.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ConfigurationSingle extends ConfigurationSingle {
  @override
  final Configuration data;

  factory _$ConfigurationSingle(
          [void Function(ConfigurationSingleBuilder)? updates]) =>
      (ConfigurationSingleBuilder()..update(updates))._build();

  _$ConfigurationSingle._({required this.data}) : super._();
  @override
  ConfigurationSingle rebuild(
          void Function(ConfigurationSingleBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ConfigurationSingleBuilder toBuilder() =>
      ConfigurationSingleBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ConfigurationSingle && data == other.data;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, data.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ConfigurationSingle')
          ..add('data', data))
        .toString();
  }
}

class ConfigurationSingleBuilder
    implements Builder<ConfigurationSingle, ConfigurationSingleBuilder> {
  _$ConfigurationSingle? _$v;

  ConfigurationBuilder? _data;
  ConfigurationBuilder get data => _$this._data ??= ConfigurationBuilder();
  set data(ConfigurationBuilder? data) => _$this._data = data;

  ConfigurationSingleBuilder() {
    ConfigurationSingle._defaults(this);
  }

  ConfigurationSingleBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _data = $v.data.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ConfigurationSingle other) {
    _$v = other as _$ConfigurationSingle;
  }

  @override
  void update(void Function(ConfigurationSingleBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ConfigurationSingle build() => _build();

  _$ConfigurationSingle _build() {
    _$ConfigurationSingle _$result;
    try {
      _$result = _$v ??
          _$ConfigurationSingle._(
            data: data.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'data';
        data.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'ConfigurationSingle', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
