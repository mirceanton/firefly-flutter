// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'preference_update.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$PreferenceUpdate extends PreferenceUpdate {
  @override
  final PolymorphicProperty data;

  factory _$PreferenceUpdate(
          [void Function(PreferenceUpdateBuilder)? updates]) =>
      (PreferenceUpdateBuilder()..update(updates))._build();

  _$PreferenceUpdate._({required this.data}) : super._();
  @override
  PreferenceUpdate rebuild(void Function(PreferenceUpdateBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  PreferenceUpdateBuilder toBuilder() =>
      PreferenceUpdateBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is PreferenceUpdate && data == other.data;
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
    return (newBuiltValueToStringHelper(r'PreferenceUpdate')..add('data', data))
        .toString();
  }
}

class PreferenceUpdateBuilder
    implements Builder<PreferenceUpdate, PreferenceUpdateBuilder> {
  _$PreferenceUpdate? _$v;

  PolymorphicPropertyBuilder? _data;
  PolymorphicPropertyBuilder get data =>
      _$this._data ??= PolymorphicPropertyBuilder();
  set data(PolymorphicPropertyBuilder? data) => _$this._data = data;

  PreferenceUpdateBuilder() {
    PreferenceUpdate._defaults(this);
  }

  PreferenceUpdateBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _data = $v.data.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(PreferenceUpdate other) {
    _$v = other as _$PreferenceUpdate;
  }

  @override
  void update(void Function(PreferenceUpdateBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  PreferenceUpdate build() => _build();

  _$PreferenceUpdate _build() {
    _$PreferenceUpdate _$result;
    try {
      _$result = _$v ??
          _$PreferenceUpdate._(
            data: data.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'data';
        data.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'PreferenceUpdate', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
