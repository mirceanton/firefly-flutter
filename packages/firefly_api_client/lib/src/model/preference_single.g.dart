// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'preference_single.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$PreferenceSingle extends PreferenceSingle {
  @override
  final PreferenceRead data;

  factory _$PreferenceSingle(
          [void Function(PreferenceSingleBuilder)? updates]) =>
      (PreferenceSingleBuilder()..update(updates))._build();

  _$PreferenceSingle._({required this.data}) : super._();
  @override
  PreferenceSingle rebuild(void Function(PreferenceSingleBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  PreferenceSingleBuilder toBuilder() =>
      PreferenceSingleBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is PreferenceSingle && data == other.data;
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
    return (newBuiltValueToStringHelper(r'PreferenceSingle')..add('data', data))
        .toString();
  }
}

class PreferenceSingleBuilder
    implements Builder<PreferenceSingle, PreferenceSingleBuilder> {
  _$PreferenceSingle? _$v;

  PreferenceReadBuilder? _data;
  PreferenceReadBuilder get data => _$this._data ??= PreferenceReadBuilder();
  set data(PreferenceReadBuilder? data) => _$this._data = data;

  PreferenceSingleBuilder() {
    PreferenceSingle._defaults(this);
  }

  PreferenceSingleBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _data = $v.data.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(PreferenceSingle other) {
    _$v = other as _$PreferenceSingle;
  }

  @override
  void update(void Function(PreferenceSingleBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  PreferenceSingle build() => _build();

  _$PreferenceSingle _build() {
    _$PreferenceSingle _$result;
    try {
      _$result = _$v ??
          _$PreferenceSingle._(
            data: data.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'data';
        data.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'PreferenceSingle', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
