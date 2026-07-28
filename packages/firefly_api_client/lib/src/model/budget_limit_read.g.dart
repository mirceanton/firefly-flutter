// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'budget_limit_read.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$BudgetLimitRead extends BudgetLimitRead {
  @override
  final String type;
  @override
  final String id;
  @override
  final BudgetLimitProperties attributes;

  factory _$BudgetLimitRead([void Function(BudgetLimitReadBuilder)? updates]) =>
      (BudgetLimitReadBuilder()..update(updates))._build();

  _$BudgetLimitRead._(
      {required this.type, required this.id, required this.attributes})
      : super._();
  @override
  BudgetLimitRead rebuild(void Function(BudgetLimitReadBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  BudgetLimitReadBuilder toBuilder() => BudgetLimitReadBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is BudgetLimitRead &&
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
    return (newBuiltValueToStringHelper(r'BudgetLimitRead')
          ..add('type', type)
          ..add('id', id)
          ..add('attributes', attributes))
        .toString();
  }
}

class BudgetLimitReadBuilder
    implements Builder<BudgetLimitRead, BudgetLimitReadBuilder> {
  _$BudgetLimitRead? _$v;

  String? _type;
  String? get type => _$this._type;
  set type(String? type) => _$this._type = type;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  BudgetLimitPropertiesBuilder? _attributes;
  BudgetLimitPropertiesBuilder get attributes =>
      _$this._attributes ??= BudgetLimitPropertiesBuilder();
  set attributes(BudgetLimitPropertiesBuilder? attributes) =>
      _$this._attributes = attributes;

  BudgetLimitReadBuilder() {
    BudgetLimitRead._defaults(this);
  }

  BudgetLimitReadBuilder get _$this {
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
  void replace(BudgetLimitRead other) {
    _$v = other as _$BudgetLimitRead;
  }

  @override
  void update(void Function(BudgetLimitReadBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  BudgetLimitRead build() => _build();

  _$BudgetLimitRead _build() {
    _$BudgetLimitRead _$result;
    try {
      _$result = _$v ??
          _$BudgetLimitRead._(
            type: BuiltValueNullFieldError.checkNotNull(
                type, r'BudgetLimitRead', 'type'),
            id: BuiltValueNullFieldError.checkNotNull(
                id, r'BudgetLimitRead', 'id'),
            attributes: attributes.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'attributes';
        attributes.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'BudgetLimitRead', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
