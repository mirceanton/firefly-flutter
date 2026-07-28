// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'autocomplete_transaction_type.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$AutocompleteTransactionType extends AutocompleteTransactionType {
  @override
  final String id;
  @override
  final String name;
  @override
  final String type;

  factory _$AutocompleteTransactionType(
          [void Function(AutocompleteTransactionTypeBuilder)? updates]) =>
      (AutocompleteTransactionTypeBuilder()..update(updates))._build();

  _$AutocompleteTransactionType._(
      {required this.id, required this.name, required this.type})
      : super._();
  @override
  AutocompleteTransactionType rebuild(
          void Function(AutocompleteTransactionTypeBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  AutocompleteTransactionTypeBuilder toBuilder() =>
      AutocompleteTransactionTypeBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is AutocompleteTransactionType &&
        id == other.id &&
        name == other.name &&
        type == other.type;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, type.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'AutocompleteTransactionType')
          ..add('id', id)
          ..add('name', name)
          ..add('type', type))
        .toString();
  }
}

class AutocompleteTransactionTypeBuilder
    implements
        Builder<AutocompleteTransactionType,
            AutocompleteTransactionTypeBuilder> {
  _$AutocompleteTransactionType? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  String? _type;
  String? get type => _$this._type;
  set type(String? type) => _$this._type = type;

  AutocompleteTransactionTypeBuilder() {
    AutocompleteTransactionType._defaults(this);
  }

  AutocompleteTransactionTypeBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _name = $v.name;
      _type = $v.type;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(AutocompleteTransactionType other) {
    _$v = other as _$AutocompleteTransactionType;
  }

  @override
  void update(void Function(AutocompleteTransactionTypeBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  AutocompleteTransactionType build() => _build();

  _$AutocompleteTransactionType _build() {
    final _$result = _$v ??
        _$AutocompleteTransactionType._(
          id: BuiltValueNullFieldError.checkNotNull(
              id, r'AutocompleteTransactionType', 'id'),
          name: BuiltValueNullFieldError.checkNotNull(
              name, r'AutocompleteTransactionType', 'name'),
          type: BuiltValueNullFieldError.checkNotNull(
              type, r'AutocompleteTransactionType', 'type'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
