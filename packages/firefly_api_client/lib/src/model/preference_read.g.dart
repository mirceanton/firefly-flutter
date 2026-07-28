// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'preference_read.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$PreferenceRead extends PreferenceRead {
  @override
  final String type;
  @override
  final String id;
  @override
  final Preference attributes;

  factory _$PreferenceRead([void Function(PreferenceReadBuilder)? updates]) =>
      (PreferenceReadBuilder()..update(updates))._build();

  _$PreferenceRead._(
      {required this.type, required this.id, required this.attributes})
      : super._();
  @override
  PreferenceRead rebuild(void Function(PreferenceReadBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  PreferenceReadBuilder toBuilder() => PreferenceReadBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is PreferenceRead &&
        type == other.type &&
        id == other.id &&
        attributes == other.attributes;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, type.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, attributes.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'PreferenceRead')
          ..add('type', type)
          ..add('id', id)
          ..add('attributes', attributes))
        .toString();
  }
}

class PreferenceReadBuilder
    implements Builder<PreferenceRead, PreferenceReadBuilder> {
  _$PreferenceRead? _$v;

  String? _type;
  String? get type => _$this._type;
  set type(String? type) => _$this._type = type;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  PreferenceBuilder? _attributes;
  PreferenceBuilder get attributes =>
      _$this._attributes ??= PreferenceBuilder();
  set attributes(PreferenceBuilder? attributes) =>
      _$this._attributes = attributes;

  PreferenceReadBuilder() {
    PreferenceRead._defaults(this);
  }

  PreferenceReadBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _type = $v.type;
      _id = $v.id;
      _attributes = $v.attributes.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(PreferenceRead other) {
    _$v = other as _$PreferenceRead;
  }

  @override
  void update(void Function(PreferenceReadBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  PreferenceRead build() => _build();

  _$PreferenceRead _build() {
    _$PreferenceRead _$result;
    try {
      _$result = _$v ??
          _$PreferenceRead._(
            type: BuiltValueNullFieldError.checkNotNull(
                type, r'PreferenceRead', 'type'),
            id: BuiltValueNullFieldError.checkNotNull(
                id, r'PreferenceRead', 'id'),
            attributes: attributes.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'attributes';
        attributes.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'PreferenceRead', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
