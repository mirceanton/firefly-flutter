// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'category_properties.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$CategoryProperties extends CategoryProperties {
  @override
  final DateTime? createdAt;
  @override
  final DateTime? updatedAt;
  @override
  final String name;
  @override
  final String? notes;
  @override
  final bool? objectHasCurrencySetting;
  @override
  final String? primaryCurrencyId;
  @override
  final String? primaryCurrencyName;
  @override
  final String? primaryCurrencyCode;
  @override
  final String? primaryCurrencySymbol;
  @override
  final int? primaryCurrencyDecimalPlaces;
  @override
  final BuiltList<ArrayEntryWithCurrencyAndSum>? spent;
  @override
  final BuiltList<ArrayEntryWithCurrencyAndSum>? pcSpent;
  @override
  final BuiltList<ArrayEntryWithCurrencyAndSum>? earned;
  @override
  final BuiltList<ArrayEntryWithCurrencyAndSum>? pcEarned;
  @override
  final BuiltList<ArrayEntryWithCurrencyAndSum>? transferred;
  @override
  final BuiltList<ArrayEntryWithCurrencyAndSum>? pcTransferred;

  factory _$CategoryProperties(
          [void Function(CategoryPropertiesBuilder)? updates]) =>
      (CategoryPropertiesBuilder()..update(updates))._build();

  _$CategoryProperties._(
      {this.createdAt,
      this.updatedAt,
      required this.name,
      this.notes,
      this.objectHasCurrencySetting,
      this.primaryCurrencyId,
      this.primaryCurrencyName,
      this.primaryCurrencyCode,
      this.primaryCurrencySymbol,
      this.primaryCurrencyDecimalPlaces,
      this.spent,
      this.pcSpent,
      this.earned,
      this.pcEarned,
      this.transferred,
      this.pcTransferred})
      : super._();
  @override
  CategoryProperties rebuild(
          void Function(CategoryPropertiesBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  CategoryPropertiesBuilder toBuilder() =>
      CategoryPropertiesBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is CategoryProperties &&
        createdAt == other.createdAt &&
        updatedAt == other.updatedAt &&
        name == other.name &&
        notes == other.notes &&
        objectHasCurrencySetting == other.objectHasCurrencySetting &&
        primaryCurrencyId == other.primaryCurrencyId &&
        primaryCurrencyName == other.primaryCurrencyName &&
        primaryCurrencyCode == other.primaryCurrencyCode &&
        primaryCurrencySymbol == other.primaryCurrencySymbol &&
        primaryCurrencyDecimalPlaces == other.primaryCurrencyDecimalPlaces &&
        spent == other.spent &&
        pcSpent == other.pcSpent &&
        earned == other.earned &&
        pcEarned == other.pcEarned &&
        transferred == other.transferred &&
        pcTransferred == other.pcTransferred;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, createdAt.hashCode);
    _$hash = $jc(_$hash, updatedAt.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, notes.hashCode);
    _$hash = $jc(_$hash, objectHasCurrencySetting.hashCode);
    _$hash = $jc(_$hash, primaryCurrencyId.hashCode);
    _$hash = $jc(_$hash, primaryCurrencyName.hashCode);
    _$hash = $jc(_$hash, primaryCurrencyCode.hashCode);
    _$hash = $jc(_$hash, primaryCurrencySymbol.hashCode);
    _$hash = $jc(_$hash, primaryCurrencyDecimalPlaces.hashCode);
    _$hash = $jc(_$hash, spent.hashCode);
    _$hash = $jc(_$hash, pcSpent.hashCode);
    _$hash = $jc(_$hash, earned.hashCode);
    _$hash = $jc(_$hash, pcEarned.hashCode);
    _$hash = $jc(_$hash, transferred.hashCode);
    _$hash = $jc(_$hash, pcTransferred.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'CategoryProperties')
          ..add('createdAt', createdAt)
          ..add('updatedAt', updatedAt)
          ..add('name', name)
          ..add('notes', notes)
          ..add('objectHasCurrencySetting', objectHasCurrencySetting)
          ..add('primaryCurrencyId', primaryCurrencyId)
          ..add('primaryCurrencyName', primaryCurrencyName)
          ..add('primaryCurrencyCode', primaryCurrencyCode)
          ..add('primaryCurrencySymbol', primaryCurrencySymbol)
          ..add('primaryCurrencyDecimalPlaces', primaryCurrencyDecimalPlaces)
          ..add('spent', spent)
          ..add('pcSpent', pcSpent)
          ..add('earned', earned)
          ..add('pcEarned', pcEarned)
          ..add('transferred', transferred)
          ..add('pcTransferred', pcTransferred))
        .toString();
  }
}

class CategoryPropertiesBuilder
    implements Builder<CategoryProperties, CategoryPropertiesBuilder> {
  _$CategoryProperties? _$v;

  DateTime? _createdAt;
  DateTime? get createdAt => _$this._createdAt;
  set createdAt(DateTime? createdAt) => _$this._createdAt = createdAt;

  DateTime? _updatedAt;
  DateTime? get updatedAt => _$this._updatedAt;
  set updatedAt(DateTime? updatedAt) => _$this._updatedAt = updatedAt;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  String? _notes;
  String? get notes => _$this._notes;
  set notes(String? notes) => _$this._notes = notes;

  bool? _objectHasCurrencySetting;
  bool? get objectHasCurrencySetting => _$this._objectHasCurrencySetting;
  set objectHasCurrencySetting(bool? objectHasCurrencySetting) =>
      _$this._objectHasCurrencySetting = objectHasCurrencySetting;

  String? _primaryCurrencyId;
  String? get primaryCurrencyId => _$this._primaryCurrencyId;
  set primaryCurrencyId(String? primaryCurrencyId) =>
      _$this._primaryCurrencyId = primaryCurrencyId;

  String? _primaryCurrencyName;
  String? get primaryCurrencyName => _$this._primaryCurrencyName;
  set primaryCurrencyName(String? primaryCurrencyName) =>
      _$this._primaryCurrencyName = primaryCurrencyName;

  String? _primaryCurrencyCode;
  String? get primaryCurrencyCode => _$this._primaryCurrencyCode;
  set primaryCurrencyCode(String? primaryCurrencyCode) =>
      _$this._primaryCurrencyCode = primaryCurrencyCode;

  String? _primaryCurrencySymbol;
  String? get primaryCurrencySymbol => _$this._primaryCurrencySymbol;
  set primaryCurrencySymbol(String? primaryCurrencySymbol) =>
      _$this._primaryCurrencySymbol = primaryCurrencySymbol;

  int? _primaryCurrencyDecimalPlaces;
  int? get primaryCurrencyDecimalPlaces => _$this._primaryCurrencyDecimalPlaces;
  set primaryCurrencyDecimalPlaces(int? primaryCurrencyDecimalPlaces) =>
      _$this._primaryCurrencyDecimalPlaces = primaryCurrencyDecimalPlaces;

  ListBuilder<ArrayEntryWithCurrencyAndSum>? _spent;
  ListBuilder<ArrayEntryWithCurrencyAndSum> get spent =>
      _$this._spent ??= ListBuilder<ArrayEntryWithCurrencyAndSum>();
  set spent(ListBuilder<ArrayEntryWithCurrencyAndSum>? spent) =>
      _$this._spent = spent;

  ListBuilder<ArrayEntryWithCurrencyAndSum>? _pcSpent;
  ListBuilder<ArrayEntryWithCurrencyAndSum> get pcSpent =>
      _$this._pcSpent ??= ListBuilder<ArrayEntryWithCurrencyAndSum>();
  set pcSpent(ListBuilder<ArrayEntryWithCurrencyAndSum>? pcSpent) =>
      _$this._pcSpent = pcSpent;

  ListBuilder<ArrayEntryWithCurrencyAndSum>? _earned;
  ListBuilder<ArrayEntryWithCurrencyAndSum> get earned =>
      _$this._earned ??= ListBuilder<ArrayEntryWithCurrencyAndSum>();
  set earned(ListBuilder<ArrayEntryWithCurrencyAndSum>? earned) =>
      _$this._earned = earned;

  ListBuilder<ArrayEntryWithCurrencyAndSum>? _pcEarned;
  ListBuilder<ArrayEntryWithCurrencyAndSum> get pcEarned =>
      _$this._pcEarned ??= ListBuilder<ArrayEntryWithCurrencyAndSum>();
  set pcEarned(ListBuilder<ArrayEntryWithCurrencyAndSum>? pcEarned) =>
      _$this._pcEarned = pcEarned;

  ListBuilder<ArrayEntryWithCurrencyAndSum>? _transferred;
  ListBuilder<ArrayEntryWithCurrencyAndSum> get transferred =>
      _$this._transferred ??= ListBuilder<ArrayEntryWithCurrencyAndSum>();
  set transferred(ListBuilder<ArrayEntryWithCurrencyAndSum>? transferred) =>
      _$this._transferred = transferred;

  ListBuilder<ArrayEntryWithCurrencyAndSum>? _pcTransferred;
  ListBuilder<ArrayEntryWithCurrencyAndSum> get pcTransferred =>
      _$this._pcTransferred ??= ListBuilder<ArrayEntryWithCurrencyAndSum>();
  set pcTransferred(ListBuilder<ArrayEntryWithCurrencyAndSum>? pcTransferred) =>
      _$this._pcTransferred = pcTransferred;

  CategoryPropertiesBuilder() {
    CategoryProperties._defaults(this);
  }

  CategoryPropertiesBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _createdAt = $v.createdAt;
      _updatedAt = $v.updatedAt;
      _name = $v.name;
      _notes = $v.notes;
      _objectHasCurrencySetting = $v.objectHasCurrencySetting;
      _primaryCurrencyId = $v.primaryCurrencyId;
      _primaryCurrencyName = $v.primaryCurrencyName;
      _primaryCurrencyCode = $v.primaryCurrencyCode;
      _primaryCurrencySymbol = $v.primaryCurrencySymbol;
      _primaryCurrencyDecimalPlaces = $v.primaryCurrencyDecimalPlaces;
      _spent = $v.spent?.toBuilder();
      _pcSpent = $v.pcSpent?.toBuilder();
      _earned = $v.earned?.toBuilder();
      _pcEarned = $v.pcEarned?.toBuilder();
      _transferred = $v.transferred?.toBuilder();
      _pcTransferred = $v.pcTransferred?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(CategoryProperties other) {
    _$v = other as _$CategoryProperties;
  }

  @override
  void update(void Function(CategoryPropertiesBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  CategoryProperties build() => _build();

  _$CategoryProperties _build() {
    _$CategoryProperties _$result;
    try {
      _$result = _$v ??
          _$CategoryProperties._(
            createdAt: createdAt,
            updatedAt: updatedAt,
            name: BuiltValueNullFieldError.checkNotNull(
                name, r'CategoryProperties', 'name'),
            notes: notes,
            objectHasCurrencySetting: objectHasCurrencySetting,
            primaryCurrencyId: primaryCurrencyId,
            primaryCurrencyName: primaryCurrencyName,
            primaryCurrencyCode: primaryCurrencyCode,
            primaryCurrencySymbol: primaryCurrencySymbol,
            primaryCurrencyDecimalPlaces: primaryCurrencyDecimalPlaces,
            spent: _spent?.build(),
            pcSpent: _pcSpent?.build(),
            earned: _earned?.build(),
            pcEarned: _pcEarned?.build(),
            transferred: _transferred?.build(),
            pcTransferred: _pcTransferred?.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'spent';
        _spent?.build();
        _$failedField = 'pcSpent';
        _pcSpent?.build();
        _$failedField = 'earned';
        _earned?.build();
        _$failedField = 'pcEarned';
        _pcEarned?.build();
        _$failedField = 'transferred';
        _transferred?.build();
        _$failedField = 'pcTransferred';
        _pcTransferred?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'CategoryProperties', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
