// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'account_read.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$AccountRead extends AccountRead {
  @override
  final String type;
  @override
  final String id;
  @override
  final AccountProperties attributes;

  factory _$AccountRead([void Function(AccountReadBuilder)? updates]) =>
      (AccountReadBuilder()..update(updates))._build();

  _$AccountRead._(
      {required this.type, required this.id, required this.attributes})
      : super._();
  @override
  AccountRead rebuild(void Function(AccountReadBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  AccountReadBuilder toBuilder() => AccountReadBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is AccountRead &&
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
    return (newBuiltValueToStringHelper(r'AccountRead')
          ..add('type', type)
          ..add('id', id)
          ..add('attributes', attributes))
        .toString();
  }
}

class AccountReadBuilder implements Builder<AccountRead, AccountReadBuilder> {
  _$AccountRead? _$v;

  String? _type;
  String? get type => _$this._type;
  set type(String? type) => _$this._type = type;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  AccountPropertiesBuilder? _attributes;
  AccountPropertiesBuilder get attributes =>
      _$this._attributes ??= AccountPropertiesBuilder();
  set attributes(AccountPropertiesBuilder? attributes) =>
      _$this._attributes = attributes;

  AccountReadBuilder() {
    AccountRead._defaults(this);
  }

  AccountReadBuilder get _$this {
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
  void replace(AccountRead other) {
    _$v = other as _$AccountRead;
  }

  @override
  void update(void Function(AccountReadBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  AccountRead build() => _build();

  _$AccountRead _build() {
    _$AccountRead _$result;
    try {
      _$result = _$v ??
          _$AccountRead._(
            type: BuiltValueNullFieldError.checkNotNull(
                type, r'AccountRead', 'type'),
            id: BuiltValueNullFieldError.checkNotNull(id, r'AccountRead', 'id'),
            attributes: attributes.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'attributes';
        attributes.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'AccountRead', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
