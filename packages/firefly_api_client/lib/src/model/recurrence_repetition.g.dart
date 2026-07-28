// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'recurrence_repetition.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$RecurrenceRepetition extends RecurrenceRepetition {
  @override
  final String? id;
  @override
  final DateTime? createdAt;
  @override
  final DateTime? updatedAt;
  @override
  final RecurrenceRepetitionType type;
  @override
  final String moment;
  @override
  final int? skip;
  @override
  final int? weekend;
  @override
  final String? description;
  @override
  final BuiltList<DateTime>? occurrences;

  factory _$RecurrenceRepetition(
          [void Function(RecurrenceRepetitionBuilder)? updates]) =>
      (RecurrenceRepetitionBuilder()..update(updates))._build();

  _$RecurrenceRepetition._(
      {this.id,
      this.createdAt,
      this.updatedAt,
      required this.type,
      required this.moment,
      this.skip,
      this.weekend,
      this.description,
      this.occurrences})
      : super._();
  @override
  RecurrenceRepetition rebuild(
          void Function(RecurrenceRepetitionBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  RecurrenceRepetitionBuilder toBuilder() =>
      RecurrenceRepetitionBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is RecurrenceRepetition &&
        id == other.id &&
        createdAt == other.createdAt &&
        updatedAt == other.updatedAt &&
        type == other.type &&
        moment == other.moment &&
        skip == other.skip &&
        weekend == other.weekend &&
        description == other.description &&
        occurrences == other.occurrences;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, createdAt.hashCode);
    _$hash = $jc(_$hash, updatedAt.hashCode);
    _$hash = $jc(_$hash, type.hashCode);
    _$hash = $jc(_$hash, moment.hashCode);
    _$hash = $jc(_$hash, skip.hashCode);
    _$hash = $jc(_$hash, weekend.hashCode);
    _$hash = $jc(_$hash, description.hashCode);
    _$hash = $jc(_$hash, occurrences.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'RecurrenceRepetition')
          ..add('id', id)
          ..add('createdAt', createdAt)
          ..add('updatedAt', updatedAt)
          ..add('type', type)
          ..add('moment', moment)
          ..add('skip', skip)
          ..add('weekend', weekend)
          ..add('description', description)
          ..add('occurrences', occurrences))
        .toString();
  }
}

class RecurrenceRepetitionBuilder
    implements Builder<RecurrenceRepetition, RecurrenceRepetitionBuilder> {
  _$RecurrenceRepetition? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  DateTime? _createdAt;
  DateTime? get createdAt => _$this._createdAt;
  set createdAt(DateTime? createdAt) => _$this._createdAt = createdAt;

  DateTime? _updatedAt;
  DateTime? get updatedAt => _$this._updatedAt;
  set updatedAt(DateTime? updatedAt) => _$this._updatedAt = updatedAt;

  RecurrenceRepetitionType? _type;
  RecurrenceRepetitionType? get type => _$this._type;
  set type(RecurrenceRepetitionType? type) => _$this._type = type;

  String? _moment;
  String? get moment => _$this._moment;
  set moment(String? moment) => _$this._moment = moment;

  int? _skip;
  int? get skip => _$this._skip;
  set skip(int? skip) => _$this._skip = skip;

  int? _weekend;
  int? get weekend => _$this._weekend;
  set weekend(int? weekend) => _$this._weekend = weekend;

  String? _description;
  String? get description => _$this._description;
  set description(String? description) => _$this._description = description;

  ListBuilder<DateTime>? _occurrences;
  ListBuilder<DateTime> get occurrences =>
      _$this._occurrences ??= ListBuilder<DateTime>();
  set occurrences(ListBuilder<DateTime>? occurrences) =>
      _$this._occurrences = occurrences;

  RecurrenceRepetitionBuilder() {
    RecurrenceRepetition._defaults(this);
  }

  RecurrenceRepetitionBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _createdAt = $v.createdAt;
      _updatedAt = $v.updatedAt;
      _type = $v.type;
      _moment = $v.moment;
      _skip = $v.skip;
      _weekend = $v.weekend;
      _description = $v.description;
      _occurrences = $v.occurrences?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(RecurrenceRepetition other) {
    _$v = other as _$RecurrenceRepetition;
  }

  @override
  void update(void Function(RecurrenceRepetitionBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  RecurrenceRepetition build() => _build();

  _$RecurrenceRepetition _build() {
    _$RecurrenceRepetition _$result;
    try {
      _$result = _$v ??
          _$RecurrenceRepetition._(
            id: id,
            createdAt: createdAt,
            updatedAt: updatedAt,
            type: BuiltValueNullFieldError.checkNotNull(
                type, r'RecurrenceRepetition', 'type'),
            moment: BuiltValueNullFieldError.checkNotNull(
                moment, r'RecurrenceRepetition', 'moment'),
            skip: skip,
            weekend: weekend,
            description: description,
            occurrences: _occurrences?.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'occurrences';
        _occurrences?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'RecurrenceRepetition', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
