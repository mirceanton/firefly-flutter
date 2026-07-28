// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'preference.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$Preference extends Preference {
  @override
  final DateTime? createdAt;
  @override
  final DateTime? updatedAt;
  @override
  final String name;
  @override
  final PolymorphicProperty data;

  factory _$Preference([void Function(PreferenceBuilder)? updates]) =>
      (PreferenceBuilder()..update(updates))._build();

  _$Preference._(
      {this.createdAt, this.updatedAt, required this.name, required this.data})
      : super._();
  @override
  Preference rebuild(void Function(PreferenceBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  PreferenceBuilder toBuilder() => PreferenceBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is Preference &&
        createdAt == other.createdAt &&
        updatedAt == other.updatedAt &&
        name == other.name &&
        data == other.data;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, createdAt.hashCode);
    _$hash = $jc(_$hash, updatedAt.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, data.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'Preference')
          ..add('createdAt', createdAt)
          ..add('updatedAt', updatedAt)
          ..add('name', name)
          ..add('data', data))
        .toString();
  }
}

class PreferenceBuilder implements Builder<Preference, PreferenceBuilder> {
  _$Preference? _$v;

  DateTime? _createdAt;
  DateTime? get createdAt => _$this._createdAt;
  set createdAt(DateTime? createdAt) => _$this._createdAt = createdAt;

  DateTime? _updatedAt;
  DateTime? get updatedAt => _$this._updatedAt;
  set updatedAt(DateTime? updatedAt) => _$this._updatedAt = updatedAt;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  PolymorphicPropertyBuilder? _data;
  PolymorphicPropertyBuilder get data =>
      _$this._data ??= PolymorphicPropertyBuilder();
  set data(PolymorphicPropertyBuilder? data) => _$this._data = data;

  PreferenceBuilder() {
    Preference._defaults(this);
  }

  PreferenceBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _createdAt = $v.createdAt;
      _updatedAt = $v.updatedAt;
      _name = $v.name;
      _data = $v.data.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(Preference other) {
    _$v = other as _$Preference;
  }

  @override
  void update(void Function(PreferenceBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  Preference build() => _build();

  _$Preference _build() {
    _$Preference _$result;
    try {
      _$result = _$v ??
          _$Preference._(
            createdAt: createdAt,
            updatedAt: updatedAt,
            name: BuiltValueNullFieldError.checkNotNull(
                name, r'Preference', 'name'),
            data: data.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'data';
        data.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'Preference', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
