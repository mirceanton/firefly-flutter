// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'recurrence_store.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$RecurrenceStore extends RecurrenceStore {
  @override
  final RecurrenceTransactionType type;
  @override
  final String title;
  @override
  final String? description;
  @override
  final Date firstDate;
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
  final BuiltList<RecurrenceRepetitionStore> repetitions;
  @override
  final BuiltList<RecurrenceTransactionStore> transactions;

  factory _$RecurrenceStore([void Function(RecurrenceStoreBuilder)? updates]) =>
      (RecurrenceStoreBuilder()..update(updates))._build();

  _$RecurrenceStore._(
      {required this.type,
      required this.title,
      this.description,
      required this.firstDate,
      this.repeatUntil,
      this.nrOfRepetitions,
      this.applyRules,
      this.active,
      this.notes,
      required this.repetitions,
      required this.transactions})
      : super._();
  @override
  RecurrenceStore rebuild(void Function(RecurrenceStoreBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  RecurrenceStoreBuilder toBuilder() => RecurrenceStoreBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is RecurrenceStore &&
        type == other.type &&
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
    _$hash = $jc(_$hash, type.hashCode);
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
    return (newBuiltValueToStringHelper(r'RecurrenceStore')
          ..add('type', type)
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

class RecurrenceStoreBuilder
    implements Builder<RecurrenceStore, RecurrenceStoreBuilder> {
  _$RecurrenceStore? _$v;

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

  ListBuilder<RecurrenceRepetitionStore>? _repetitions;
  ListBuilder<RecurrenceRepetitionStore> get repetitions =>
      _$this._repetitions ??= ListBuilder<RecurrenceRepetitionStore>();
  set repetitions(ListBuilder<RecurrenceRepetitionStore>? repetitions) =>
      _$this._repetitions = repetitions;

  ListBuilder<RecurrenceTransactionStore>? _transactions;
  ListBuilder<RecurrenceTransactionStore> get transactions =>
      _$this._transactions ??= ListBuilder<RecurrenceTransactionStore>();
  set transactions(ListBuilder<RecurrenceTransactionStore>? transactions) =>
      _$this._transactions = transactions;

  RecurrenceStoreBuilder() {
    RecurrenceStore._defaults(this);
  }

  RecurrenceStoreBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _type = $v.type;
      _title = $v.title;
      _description = $v.description;
      _firstDate = $v.firstDate;
      _repeatUntil = $v.repeatUntil;
      _nrOfRepetitions = $v.nrOfRepetitions;
      _applyRules = $v.applyRules;
      _active = $v.active;
      _notes = $v.notes;
      _repetitions = $v.repetitions.toBuilder();
      _transactions = $v.transactions.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(RecurrenceStore other) {
    _$v = other as _$RecurrenceStore;
  }

  @override
  void update(void Function(RecurrenceStoreBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  RecurrenceStore build() => _build();

  _$RecurrenceStore _build() {
    _$RecurrenceStore _$result;
    try {
      _$result = _$v ??
          _$RecurrenceStore._(
            type: BuiltValueNullFieldError.checkNotNull(
                type, r'RecurrenceStore', 'type'),
            title: BuiltValueNullFieldError.checkNotNull(
                title, r'RecurrenceStore', 'title'),
            description: description,
            firstDate: BuiltValueNullFieldError.checkNotNull(
                firstDate, r'RecurrenceStore', 'firstDate'),
            repeatUntil: repeatUntil,
            nrOfRepetitions: nrOfRepetitions,
            applyRules: applyRules,
            active: active,
            notes: notes,
            repetitions: repetitions.build(),
            transactions: transactions.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'repetitions';
        repetitions.build();
        _$failedField = 'transactions';
        transactions.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'RecurrenceStore', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
