// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'configuration_update.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ConfigurationUpdate extends ConfigurationUpdate {
  @override
  final PolymorphicProperty value;

  factory _$ConfigurationUpdate(
          [void Function(ConfigurationUpdateBuilder)? updates]) =>
      (ConfigurationUpdateBuilder()..update(updates))._build();

  _$ConfigurationUpdate._({required this.value}) : super._();
  @override
  ConfigurationUpdate rebuild(
          void Function(ConfigurationUpdateBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ConfigurationUpdateBuilder toBuilder() =>
      ConfigurationUpdateBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ConfigurationUpdate && value == other.value;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, value.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ConfigurationUpdate')
          ..add('value', value))
        .toString();
  }
}

class ConfigurationUpdateBuilder
    implements Builder<ConfigurationUpdate, ConfigurationUpdateBuilder> {
  _$ConfigurationUpdate? _$v;

  PolymorphicPropertyBuilder? _value;
  PolymorphicPropertyBuilder get value =>
      _$this._value ??= PolymorphicPropertyBuilder();
  set value(PolymorphicPropertyBuilder? value) => _$this._value = value;

  ConfigurationUpdateBuilder() {
    ConfigurationUpdate._defaults(this);
  }

  ConfigurationUpdateBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _value = $v.value.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ConfigurationUpdate other) {
    _$v = other as _$ConfigurationUpdate;
  }

  @override
  void update(void Function(ConfigurationUpdateBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ConfigurationUpdate build() => _build();

  _$ConfigurationUpdate _build() {
    _$ConfigurationUpdate _$result;
    try {
      _$result = _$v ??
          _$ConfigurationUpdate._(
            value: value.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'value';
        value.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'ConfigurationUpdate', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
