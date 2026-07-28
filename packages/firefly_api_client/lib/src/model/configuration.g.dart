// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'configuration.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$Configuration extends Configuration {
  @override
  final ConfigValueFilter title;
  @override
  final PolymorphicProperty value;
  @override
  final bool editable;

  factory _$Configuration([void Function(ConfigurationBuilder)? updates]) =>
      (ConfigurationBuilder()..update(updates))._build();

  _$Configuration._(
      {required this.title, required this.value, required this.editable})
      : super._();
  @override
  Configuration rebuild(void Function(ConfigurationBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ConfigurationBuilder toBuilder() => ConfigurationBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is Configuration &&
        title == other.title &&
        value == other.value &&
        editable == other.editable;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, title.hashCode);
    _$hash = $jc(_$hash, value.hashCode);
    _$hash = $jc(_$hash, editable.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'Configuration')
          ..add('title', title)
          ..add('value', value)
          ..add('editable', editable))
        .toString();
  }
}

class ConfigurationBuilder
    implements Builder<Configuration, ConfigurationBuilder> {
  _$Configuration? _$v;

  ConfigValueFilter? _title;
  ConfigValueFilter? get title => _$this._title;
  set title(ConfigValueFilter? title) => _$this._title = title;

  PolymorphicPropertyBuilder? _value;
  PolymorphicPropertyBuilder get value =>
      _$this._value ??= PolymorphicPropertyBuilder();
  set value(PolymorphicPropertyBuilder? value) => _$this._value = value;

  bool? _editable;
  bool? get editable => _$this._editable;
  set editable(bool? editable) => _$this._editable = editable;

  ConfigurationBuilder() {
    Configuration._defaults(this);
  }

  ConfigurationBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _title = $v.title;
      _value = $v.value.toBuilder();
      _editable = $v.editable;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(Configuration other) {
    _$v = other as _$Configuration;
  }

  @override
  void update(void Function(ConfigurationBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  Configuration build() => _build();

  _$Configuration _build() {
    _$Configuration _$result;
    try {
      _$result = _$v ??
          _$Configuration._(
            title: BuiltValueNullFieldError.checkNotNull(
                title, r'Configuration', 'title'),
            value: value.build(),
            editable: BuiltValueNullFieldError.checkNotNull(
                editable, r'Configuration', 'editable'),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'value';
        value.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'Configuration', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
