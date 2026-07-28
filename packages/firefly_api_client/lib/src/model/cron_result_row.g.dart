// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cron_result_row.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$CronResultRow extends CronResultRow {
  @override
  final bool? jobFired;
  @override
  final bool? jobSucceeded;
  @override
  final bool? jobErrored;
  @override
  final String? message;

  factory _$CronResultRow([void Function(CronResultRowBuilder)? updates]) =>
      (CronResultRowBuilder()..update(updates))._build();

  _$CronResultRow._(
      {this.jobFired, this.jobSucceeded, this.jobErrored, this.message})
      : super._();
  @override
  CronResultRow rebuild(void Function(CronResultRowBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  CronResultRowBuilder toBuilder() => CronResultRowBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is CronResultRow &&
        jobFired == other.jobFired &&
        jobSucceeded == other.jobSucceeded &&
        jobErrored == other.jobErrored &&
        message == other.message;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, jobFired.hashCode);
    _$hash = $jc(_$hash, jobSucceeded.hashCode);
    _$hash = $jc(_$hash, jobErrored.hashCode);
    _$hash = $jc(_$hash, message.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'CronResultRow')
          ..add('jobFired', jobFired)
          ..add('jobSucceeded', jobSucceeded)
          ..add('jobErrored', jobErrored)
          ..add('message', message))
        .toString();
  }
}

class CronResultRowBuilder
    implements Builder<CronResultRow, CronResultRowBuilder> {
  _$CronResultRow? _$v;

  bool? _jobFired;
  bool? get jobFired => _$this._jobFired;
  set jobFired(bool? jobFired) => _$this._jobFired = jobFired;

  bool? _jobSucceeded;
  bool? get jobSucceeded => _$this._jobSucceeded;
  set jobSucceeded(bool? jobSucceeded) => _$this._jobSucceeded = jobSucceeded;

  bool? _jobErrored;
  bool? get jobErrored => _$this._jobErrored;
  set jobErrored(bool? jobErrored) => _$this._jobErrored = jobErrored;

  String? _message;
  String? get message => _$this._message;
  set message(String? message) => _$this._message = message;

  CronResultRowBuilder() {
    CronResultRow._defaults(this);
  }

  CronResultRowBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _jobFired = $v.jobFired;
      _jobSucceeded = $v.jobSucceeded;
      _jobErrored = $v.jobErrored;
      _message = $v.message;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(CronResultRow other) {
    _$v = other as _$CronResultRow;
  }

  @override
  void update(void Function(CronResultRowBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  CronResultRow build() => _build();

  _$CronResultRow _build() {
    final _$result = _$v ??
        _$CronResultRow._(
          jobFired: jobFired,
          jobSucceeded: jobSucceeded,
          jobErrored: jobErrored,
          message: message,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
