// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'recurrence_properties.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$RecurrenceProperties extends RecurrenceProperties {
  @override
  final DateTime? createdAt;
  @override
  final DateTime? updatedAt;
  @override
  final RecurrenceTransactionType? type;
  @override
  final String? title;
  @override
  final String? description;
  @override
  final Date? firstDate;
  @override
  final Date? latestDate;
  @override
  final Date? repeatUntil;
  @override
  final bool? applyRules;
  @override
  final bool? active;
  @override
  final int? nrOfRepetitions;
  @override
  final String? notes;
  @override
  final BuiltList<RecurrenceRepetition>? repetitions;
  @override
  final BuiltList<RecurrenceTransaction>? transactions;

  factory _$RecurrenceProperties(
          [void Function(RecurrencePropertiesBuilder)? updates]) =>
      (RecurrencePropertiesBuilder()..update(updates))._build();

  _$RecurrenceProperties._(
      {this.createdAt,
      this.updatedAt,
      this.type,
      this.title,
      this.description,
      this.firstDate,
      this.latestDate,
      this.repeatUntil,
      this.applyRules,
      this.active,
      this.nrOfRepetitions,
      this.notes,
      this.repetitions,
      this.transactions})
      : super._();
  @override
  RecurrenceProperties rebuild(
          void Function(RecurrencePropertiesBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  RecurrencePropertiesBuilder toBuilder() =>
      RecurrencePropertiesBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is RecurrenceProperties &&
        createdAt == other.createdAt &&
        updatedAt == other.updatedAt &&
        type == other.type &&
        title == other.title &&
        description == other.description &&
        firstDate == other.firstDate &&
        latestDate == other.latestDate &&
        repeatUntil == other.repeatUntil &&
        applyRules == other.applyRules &&
        active == other.active &&
        nrOfRepetitions == other.nrOfRepetitions &&
        notes == other.notes &&
        repetitions == other.repetitions &&
        transactions == other.transactions;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, createdAt.hashCode);
    _$hash = $jc(_$hash, updatedAt.hashCode);
    _$hash = $jc(_$hash, type.hashCode);
    _$hash = $jc(_$hash, title.hashCode);
    _$hash = $jc(_$hash, description.hashCode);
    _$hash = $jc(_$hash, firstDate.hashCode);
    _$hash = $jc(_$hash, latestDate.hashCode);
    _$hash = $jc(_$hash, repeatUntil.hashCode);
    _$hash = $jc(_$hash, applyRules.hashCode);
    _$hash = $jc(_$hash, active.hashCode);
    _$hash = $jc(_$hash, nrOfRepetitions.hashCode);
    _$hash = $jc(_$hash, notes.hashCode);
    _$hash = $jc(_$hash, repetitions.hashCode);
    _$hash = $jc(_$hash, transactions.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'RecurrenceProperties')
          ..add('createdAt', createdAt)
          ..add('updatedAt', updatedAt)
          ..add('type', type)
          ..add('title', title)
          ..add('description', description)
          ..add('firstDate', firstDate)
          ..add('latestDate', latestDate)
          ..add('repeatUntil', repeatUntil)
          ..add('applyRules', applyRules)
          ..add('active', active)
          ..add('nrOfRepetitions', nrOfRepetitions)
          ..add('notes', notes)
          ..add('repetitions', repetitions)
          ..add('transactions', transactions))
        .toString();
  }
}

class RecurrencePropertiesBuilder
    implements Builder<RecurrenceProperties, RecurrencePropertiesBuilder> {
  _$RecurrenceProperties? _$v;

  DateTime? _createdAt;
  DateTime? get createdAt => _$this._createdAt;
  set createdAt(DateTime? createdAt) => _$this._createdAt = createdAt;

  DateTime? _updatedAt;
  DateTime? get updatedAt => _$this._updatedAt;
  set updatedAt(DateTime? updatedAt) => _$this._updatedAt = updatedAt;

  RecurrenceTransactionType? _type;
  RecurrenceTransactionType? get type => _$this._type;
  set type(RecurrenceTransactionType? type) => _$this._type = type;

  String? _title;
  String? get title => _$this._title;
  set title(String? title) => _$this._title = title;

  String? _description;
  String? get description => _$this._description;
  set description(String? description) => _$this._description = description;

  Date? _firstDate;
  Date? get firstDate => _$this._firstDate;
  set firstDate(Date? firstDate) => _$this._firstDate = firstDate;

  Date? _latestDate;
  Date? get latestDate => _$this._latestDate;
  set latestDate(Date? latestDate) => _$this._latestDate = latestDate;

  Date? _repeatUntil;
  Date? get repeatUntil => _$this._repeatUntil;
  set repeatUntil(Date? repeatUntil) => _$this._repeatUntil = repeatUntil;

  bool? _applyRules;
  bool? get applyRules => _$this._applyRules;
  set applyRules(bool? applyRules) => _$this._applyRules = applyRules;

  bool? _active;
  bool? get active => _$this._active;
  set active(bool? active) => _$this._active = active;

  int? _nrOfRepetitions;
  int? get nrOfRepetitions => _$this._nrOfRepetitions;
  set nrOfRepetitions(int? nrOfRepetitions) =>
      _$this._nrOfRepetitions = nrOfRepetitions;

  String? _notes;
  String? get notes => _$this._notes;
  set notes(String? notes) => _$this._notes = notes;

  ListBuilder<RecurrenceRepetition>? _repetitions;
  ListBuilder<RecurrenceRepetition> get repetitions =>
      _$this._repetitions ??= ListBuilder<RecurrenceRepetition>();
  set repetitions(ListBuilder<RecurrenceRepetition>? repetitions) =>
      _$this._repetitions = repetitions;

  ListBuilder<RecurrenceTransaction>? _transactions;
  ListBuilder<RecurrenceTransaction> get transactions =>
      _$this._transactions ??= ListBuilder<RecurrenceTransaction>();
  set transactions(ListBuilder<RecurrenceTransaction>? transactions) =>
      _$this._transactions = transactions;

  RecurrencePropertiesBuilder() {
    RecurrenceProperties._defaults(this);
  }

  RecurrencePropertiesBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _createdAt = $v.createdAt;
      _updatedAt = $v.updatedAt;
      _type = $v.type;
      _title = $v.title;
      _description = $v.description;
      _firstDate = $v.firstDate;
      _latestDate = $v.latestDate;
      _repeatUntil = $v.repeatUntil;
      _applyRules = $v.applyRules;
      _active = $v.active;
      _nrOfRepetitions = $v.nrOfRepetitions;
      _notes = $v.notes;
      _repetitions = $v.repetitions?.toBuilder();
      _transactions = $v.transactions?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(RecurrenceProperties other) {
    _$v = other as _$RecurrenceProperties;
  }

  @override
  void update(void Function(RecurrencePropertiesBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  RecurrenceProperties build() => _build();

  _$RecurrenceProperties _build() {
    _$RecurrenceProperties _$result;
    try {
      _$result = _$v ??
          _$RecurrenceProperties._(
            createdAt: createdAt,
            updatedAt: updatedAt,
            type: type,
            title: title,
            description: description,
            firstDate: firstDate,
            latestDate: latestDate,
            repeatUntil: repeatUntil,
            applyRules: applyRules,
            active: active,
            nrOfRepetitions: nrOfRepetitions,
            notes: notes,
            repetitions: _repetitions?.build(),
            transactions: _transactions?.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'repetitions';
        _repetitions?.build();
        _$failedField = 'transactions';
        _transactions?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'RecurrenceProperties', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
