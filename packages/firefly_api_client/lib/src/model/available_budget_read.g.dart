// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'available_budget_read.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$AvailableBudgetRead extends AvailableBudgetRead {
  @override
  final String type;
  @override
  final String id;
  @override
  final AvailableBudgetProperties attributes;

  factory _$AvailableBudgetRead(
          [void Function(AvailableBudgetReadBuilder)? updates]) =>
      (AvailableBudgetReadBuilder()..update(updates))._build();

  _$AvailableBudgetRead._(
      {required this.type, required this.id, required this.attributes})
      : super._();
  @override
  AvailableBudgetRead rebuild(
          void Function(AvailableBudgetReadBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  AvailableBudgetReadBuilder toBuilder() =>
      AvailableBudgetReadBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is AvailableBudgetRead &&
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
    return (newBuiltValueToStringHelper(r'AvailableBudgetRead')
          ..add('type', type)
          ..add('id', id)
          ..add('attributes', attributes))
        .toString();
  }
}

class AvailableBudgetReadBuilder
    implements Builder<AvailableBudgetRead, AvailableBudgetReadBuilder> {
  _$AvailableBudgetRead? _$v;

  String? _type;
  String? get type => _$this._type;
  set type(String? type) => _$this._type = type;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  AvailableBudgetPropertiesBuilder? _attributes;
  AvailableBudgetPropertiesBuilder get attributes =>
      _$this._attributes ??= AvailableBudgetPropertiesBuilder();
  set attributes(AvailableBudgetPropertiesBuilder? attributes) =>
      _$this._attributes = attributes;

  AvailableBudgetReadBuilder() {
    AvailableBudgetRead._defaults(this);
  }

  AvailableBudgetReadBuilder get _$this {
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
  void replace(AvailableBudgetRead other) {
    _$v = other as _$AvailableBudgetRead;
  }

  @override
  void update(void Function(AvailableBudgetReadBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  AvailableBudgetRead build() => _build();

  _$AvailableBudgetRead _build() {
    _$AvailableBudgetRead _$result;
    try {
      _$result = _$v ??
          _$AvailableBudgetRead._(
            type: BuiltValueNullFieldError.checkNotNull(
                type, r'AvailableBudgetRead', 'type'),
            id: BuiltValueNullFieldError.checkNotNull(
                id, r'AvailableBudgetRead', 'id'),
            attributes: attributes.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'attributes';
        attributes.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'AvailableBudgetRead', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
