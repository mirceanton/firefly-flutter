// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'recurrence_repetition_update.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$RecurrenceRepetitionUpdate extends RecurrenceRepetitionUpdate {
  @override
  final RecurrenceRepetitionType? type;
  @override
  final String? moment;
  @override
  final int? skip;
  @override
  final int? weekend;

  factory _$RecurrenceRepetitionUpdate(
          [void Function(RecurrenceRepetitionUpdateBuilder)? updates]) =>
      (RecurrenceRepetitionUpdateBuilder()..update(updates))._build();

  _$RecurrenceRepetitionUpdate._(
      {this.type, this.moment, this.skip, this.weekend})
      : super._();
  @override
  RecurrenceRepetitionUpdate rebuild(
          void Function(RecurrenceRepetitionUpdateBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  RecurrenceRepetitionUpdateBuilder toBuilder() =>
      RecurrenceRepetitionUpdateBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is RecurrenceRepetitionUpdate &&
        type == other.type &&
        moment == other.moment &&
        skip == other.skip &&
        weekend == other.weekend;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, type.hashCode);
    _$hash = $jc(_$hash, moment.hashCode);
    _$hash = $jc(_$hash, skip.hashCode);
    _$hash = $jc(_$hash, weekend.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'RecurrenceRepetitionUpdate')
          ..add('type', type)
          ..add('moment', moment)
          ..add('skip', skip)
          ..add('weekend', weekend))
        .toString();
  }
}

class RecurrenceRepetitionUpdateBuilder
    implements
        Builder<RecurrenceRepetitionUpdate, RecurrenceRepetitionUpdateBuilder> {
  _$RecurrenceRepetitionUpdate? _$v;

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

  RecurrenceRepetitionUpdateBuilder() {
    RecurrenceRepetitionUpdate._defaults(this);
  }

  RecurrenceRepetitionUpdateBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _type = $v.type;
      _moment = $v.moment;
      _skip = $v.skip;
      _weekend = $v.weekend;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(RecurrenceRepetitionUpdate other) {
    _$v = other as _$RecurrenceRepetitionUpdate;
  }

  @override
  void update(void Function(RecurrenceRepetitionUpdateBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  RecurrenceRepetitionUpdate build() => _build();

  _$RecurrenceRepetitionUpdate _build() {
    final _$result = _$v ??
        _$RecurrenceRepetitionUpdate._(
          type: type,
          moment: moment,
          skip: skip,
          weekend: weekend,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
