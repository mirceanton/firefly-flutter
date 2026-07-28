// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'recurrence_update.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$RecurrenceUpdate extends RecurrenceUpdate {
  @override
  final String? title;
  @override
  final String? description;
  @override
  final Date? firstDate;
  @override
  final Date? repeatUntil;
  @override
  final int? nrOfRepetitions;
  @override
  final bool? applyRules;
  @override
  final bool? active;
  @override
  final String? notes;
  @override
  final BuiltList<RecurrenceRepetitionUpdate>? repetitions;
  @override
  final BuiltList<RecurrenceTransactionUpdate>? transactions;

  factory _$RecurrenceUpdate(
          [void Function(RecurrenceUpdateBuilder)? updates]) =>
      (RecurrenceUpdateBuilder()..update(updates))._build();

  _$RecurrenceUpdate._(
      {this.title,
      this.description,
      this.firstDate,
      this.repeatUntil,
      this.nrOfRepetitions,
      this.applyRules,
      this.active,
      this.notes,
      this.repetitions,
      this.transactions})
      : super._();
  @override
  RecurrenceUpdate rebuild(void Function(RecurrenceUpdateBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  RecurrenceUpdateBuilder toBuilder() =>
      RecurrenceUpdateBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is RecurrenceUpdate &&
        title == other.title &&
        description == other.description &&
        firstDate == other.firstDate &&
        repeatUntil == other.repeatUntil &&
        nrOfRepetitions == other.nrOfRepetitions &&
        applyRules == other.applyRules &&
        active == other.active &&
        notes == other.notes &&
        repetitions == other.repetitions &&
        transactions == other.transactions;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, title.hashCode);
    _$hash = $jc(_$hash, description.hashCode);
    _$hash = $jc(_$hash, firstDate.hashCode);
    _$hash = $jc(_$hash, repeatUntil.hashCode);
    _$hash = $jc(_$hash, nrOfRepetitions.hashCode);
    _$hash = $jc(_$hash, applyRules.hashCode);
    _$hash = $jc(_$hash, active.hashCode);
    _$hash = $jc(_$hash, notes.hashCode);
    _$hash = $jc(_$hash, repetitions.hashCode);
    _$hash = $jc(_$hash, transactions.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'RecurrenceUpdate')
          ..add('title', title)
          ..add('description', description)
          ..add('firstDate', firstDate)
          ..add('repeatUntil', repeatUntil)
          ..add('nrOfRepetitions', nrOfRepetitions)
          ..add('applyRules', applyRules)
          ..add('active', active)
          ..add('notes', notes)
          ..add('repetitions', repetitions)
          ..add('transactions', transactions))
        .toString();
  }
}

class RecurrenceUpdateBuilder
    implements Builder<RecurrenceUpdate, RecurrenceUpdateBuilder> {
  _$RecurrenceUpdate? _$v;

  String? _title;
  String? get title => _$this._title;
  set title(String? title) => _$this._title = title;

  String? _description;
  String? get description => _$this._description;
  set description(String? description) => _$this._description = description;

  Date? _firstDate;
  Date? get firstDate => _$this._firstDate;
  set firstDate(Date? firstDate) => _$this._firstDate = firstDate;

  Date? _repeatUntil;
  Date? get repeatUntil => _$this._repeatUntil;
  set repeatUntil(Date? repeatUntil) => _$this._repeatUntil = repeatUntil;

  int? _nrOfRepetitions;
  int? get nrOfRepetitions => _$this._nrOfRepetitions;
  set nrOfRepetitions(int? nrOfRepetitions) =>
      _$this._nrOfRepetitions = nrOfRepetitions;

  bool? _applyRules;
  bool? get applyRules => _$this._applyRules;
  set applyRules(bool? applyRules) => _$this._applyRules = applyRules;

  bool? _active;
  bool? get active => _$this._active;
  set active(bool? active) => _$this._active = active;

  String? _notes;
  String? get notes => _$this._notes;
  set notes(String? notes) => _$this._notes = notes;

  ListBuilder<RecurrenceRepetitionUpdate>? _repetitions;
  ListBuilder<RecurrenceRepetitionUpdate> get repetitions =>
      _$this._repetitions ??= ListBuilder<RecurrenceRepetitionUpdate>();
  set repetitions(ListBuilder<RecurrenceRepetitionUpdate>? repetitions) =>
      _$this._repetitions = repetitions;

  ListBuilder<RecurrenceTransactionUpdate>? _transactions;
  ListBuilder<RecurrenceTransactionUpdate> get transactions =>
      _$this._transactions ??= ListBuilder<RecurrenceTransactionUpdate>();
  set transactions(ListBuilder<RecurrenceTransactionUpdate>? transactions) =>
      _$this._transactions = transactions;

  RecurrenceUpdateBuilder() {
    RecurrenceUpdate._defaults(this);
  }

  RecurrenceUpdateBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _title = $v.title;
      _description = $v.description;
      _firstDate = $v.firstDate;
      _repeatUntil = $v.repeatUntil;
      _nrOfRepetitions = $v.nrOfRepetitions;
      _applyRules = $v.applyRules;
      _active = $v.active;
      _notes = $v.notes;
      _repetitions = $v.repetitions?.toBuilder();
      _transactions = $v.transactions?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(RecurrenceUpdate other) {
    _$v = other as _$RecurrenceUpdate;
  }

  @override
  void update(void Function(RecurrenceUpdateBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  RecurrenceUpdate build() => _build();

  _$RecurrenceUpdate _build() {
    _$RecurrenceUpdate _$result;
    try {
      _$result = _$v ??
          _$RecurrenceUpdate._(
            title: title,
            description: description,
            firstDate: firstDate,
            repeatUntil: repeatUntil,
            nrOfRepetitions: nrOfRepetitions,
            applyRules: applyRules,
            active: active,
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
            r'RecurrenceUpdate', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
