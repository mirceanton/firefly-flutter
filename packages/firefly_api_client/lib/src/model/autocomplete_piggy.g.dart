// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'autocomplete_piggy.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$AutocompletePiggy extends AutocompletePiggy {
  @override
  final String id;
  @override
  final String name;
  @override
  final String? currencyId;
  @override
  final String? currencyCode;
  @override
  final String? currencySymbol;
  @override
  final String? currencyName;
  @override
  final int? currencyDecimalPlaces;
  @override
  final String? objectGroupId;
  @override
  final String? objectGroupTitle;

  factory _$AutocompletePiggy(
          [void Function(AutocompletePiggyBuilder)? updates]) =>
      (AutocompletePiggyBuilder()..update(updates))._build();

  _$AutocompletePiggy._(
      {required this.id,
      required this.name,
      this.currencyId,
      this.currencyCode,
      this.currencySymbol,
      this.currencyName,
      this.currencyDecimalPlaces,
      this.objectGroupId,
      this.objectGroupTitle})
      : super._();
  @override
  AutocompletePiggy rebuild(void Function(AutocompletePiggyBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  AutocompletePiggyBuilder toBuilder() =>
      AutocompletePiggyBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is AutocompletePiggy &&
        id == other.id &&
        name == other.name &&
        currencyId == other.currencyId &&
        currencyCode == other.currencyCode &&
        currencySymbol == other.currencySymbol &&
        currencyName == other.currencyName &&
        currencyDecimalPlaces == other.currencyDecimalPlaces &&
        objectGroupId == other.objectGroupId &&
        objectGroupTitle == other.objectGroupTitle;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, currencyId.hashCode);
    _$hash = $jc(_$hash, currencyCode.hashCode);
    _$hash = $jc(_$hash, currencySymbol.hashCode);
    _$hash = $jc(_$hash, currencyName.hashCode);
    _$hash = $jc(_$hash, currencyDecimalPlaces.hashCode);
    _$hash = $jc(_$hash, objectGroupId.hashCode);
    _$hash = $jc(_$hash, objectGroupTitle.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'AutocompletePiggy')
          ..add('id', id)
          ..add('name', name)
          ..add('currencyId', currencyId)
          ..add('currencyCode', currencyCode)
          ..add('currencySymbol', currencySymbol)
          ..add('currencyName', currencyName)
          ..add('currencyDecimalPlaces', currencyDecimalPlaces)
          ..add('objectGroupId', objectGroupId)
          ..add('objectGroupTitle', objectGroupTitle))
        .toString();
  }
}

class AutocompletePiggyBuilder
    implements Builder<AutocompletePiggy, AutocompletePiggyBuilder> {
  _$AutocompletePiggy? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  String? _currencyId;
  String? get currencyId => _$this._currencyId;
  set currencyId(String? currencyId) => _$this._currencyId = currencyId;

  String? _currencyCode;
  String? get currencyCode => _$this._currencyCode;
  set currencyCode(String? currencyCode) => _$this._currencyCode = currencyCode;

  String? _currencySymbol;
  String? get currencySymbol => _$this._currencySymbol;
  set currencySymbol(String? currencySymbol) =>
      _$this._currencySymbol = currencySymbol;

  String? _currencyName;
  String? get currencyName => _$this._currencyName;
  set currencyName(String? currencyName) => _$this._currencyName = currencyName;

  int? _currencyDecimalPlaces;
  int? get currencyDecimalPlaces => _$this._currencyDecimalPlaces;
  set currencyDecimalPlaces(int? currencyDecimalPlaces) =>
      _$this._currencyDecimalPlaces = currencyDecimalPlaces;

  String? _objectGroupId;
  String? get objectGroupId => _$this._objectGroupId;
  set objectGroupId(String? objectGroupId) =>
      _$this._objectGroupId = objectGroupId;

  String? _objectGroupTitle;
  String? get objectGroupTitle => _$this._objectGroupTitle;
  set objectGroupTitle(String? objectGroupTitle) =>
      _$this._objectGroupTitle = objectGroupTitle;

  AutocompletePiggyBuilder() {
    AutocompletePiggy._defaults(this);
  }

  AutocompletePiggyBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _name = $v.name;
      _currencyId = $v.currencyId;
      _currencyCode = $v.currencyCode;
      _currencySymbol = $v.currencySymbol;
      _currencyName = $v.currencyName;
      _currencyDecimalPlaces = $v.currencyDecimalPlaces;
      _objectGroupId = $v.objectGroupId;
      _objectGroupTitle = $v.objectGroupTitle;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(AutocompletePiggy other) {
    _$v = other as _$AutocompletePiggy;
  }

  @override
  void update(void Function(AutocompletePiggyBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  AutocompletePiggy build() => _build();

  _$AutocompletePiggy _build() {
    final _$result = _$v ??
        _$AutocompletePiggy._(
          id: BuiltValueNullFieldError.checkNotNull(
              id, r'AutocompletePiggy', 'id'),
          name: BuiltValueNullFieldError.checkNotNull(
              name, r'AutocompletePiggy', 'name'),
          currencyId: currencyId,
          currencyCode: currencyCode,
          currencySymbol: currencySymbol,
          currencyName: currencyName,
          currencyDecimalPlaces: currencyDecimalPlaces,
          objectGroupId: objectGroupId,
          objectGroupTitle: objectGroupTitle,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
