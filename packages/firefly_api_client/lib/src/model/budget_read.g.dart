// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'budget_read.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$BudgetRead extends BudgetRead {
  @override
  final String type;
  @override
  final String id;
  @override
  final BudgetProperties attributes;

  factory _$BudgetRead([void Function(BudgetReadBuilder)? updates]) =>
      (BudgetReadBuilder()..update(updates))._build();

  _$BudgetRead._(
      {required this.type, required this.id, required this.attributes})
      : super._();
  @override
  BudgetRead rebuild(void Function(BudgetReadBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  BudgetReadBuilder toBuilder() => BudgetReadBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is BudgetRead &&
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
    return (newBuiltValueToStringHelper(r'BudgetRead')
          ..add('type', type)
          ..add('id', id)
          ..add('attributes', attributes))
        .toString();
  }
}

class BudgetReadBuilder implements Builder<BudgetRead, BudgetReadBuilder> {
  _$BudgetRead? _$v;

  String? _type;
  String? get type => _$this._type;
  set type(String? type) => _$this._type = type;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  BudgetPropertiesBuilder? _attributes;
  BudgetPropertiesBuilder get attributes =>
      _$this._attributes ??= BudgetPropertiesBuilder();
  set attributes(BudgetPropertiesBuilder? attributes) =>
      _$this._attributes = attributes;

  BudgetReadBuilder() {
    BudgetRead._defaults(this);
  }

  BudgetReadBuilder get _$this {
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
  void replace(BudgetRead other) {
    _$v = other as _$BudgetRead;
  }

  @override
  void update(void Function(BudgetReadBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  BudgetRead build() => _build();

  _$BudgetRead _build() {
    _$BudgetRead _$result;
    try {
      _$result = _$v ??
          _$BudgetRead._(
            type: BuiltValueNullFieldError.checkNotNull(
                type, r'BudgetRead', 'type'),
            id: BuiltValueNullFieldError.checkNotNull(id, r'BudgetRead', 'id'),
            attributes: attributes.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'attributes';
        attributes.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'BudgetRead', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
