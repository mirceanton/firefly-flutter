// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cron_result.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$CronResult extends CronResult {
  @override
  final CronResultRow? recurringTransactions;
  @override
  final CronResultRow? autoBudgets;
  @override
  final CronResultRow? telemetry;

  factory _$CronResult([void Function(CronResultBuilder)? updates]) =>
      (CronResultBuilder()..update(updates))._build();

  _$CronResult._({this.recurringTransactions, this.autoBudgets, this.telemetry})
      : super._();
  @override
  CronResult rebuild(void Function(CronResultBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  CronResultBuilder toBuilder() => CronResultBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is CronResult &&
        recurringTransactions == other.recurringTransactions &&
        autoBudgets == other.autoBudgets &&
        telemetry == other.telemetry;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, recurringTransactions.hashCode);
    _$hash = $jc(_$hash, autoBudgets.hashCode);
    _$hash = $jc(_$hash, telemetry.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'CronResult')
          ..add('recurringTransactions', recurringTransactions)
          ..add('autoBudgets', autoBudgets)
          ..add('telemetry', telemetry))
        .toString();
  }
}

class CronResultBuilder implements Builder<CronResult, CronResultBuilder> {
  _$CronResult? _$v;

  CronResultRowBuilder? _recurringTransactions;
  CronResultRowBuilder get recurringTransactions =>
      _$this._recurringTransactions ??= CronResultRowBuilder();
  set recurringTransactions(CronResultRowBuilder? recurringTransactions) =>
      _$this._recurringTransactions = recurringTransactions;

  CronResultRowBuilder? _autoBudgets;
  CronResultRowBuilder get autoBudgets =>
      _$this._autoBudgets ??= CronResultRowBuilder();
  set autoBudgets(CronResultRowBuilder? autoBudgets) =>
      _$this._autoBudgets = autoBudgets;

  CronResultRowBuilder? _telemetry;
  CronResultRowBuilder get telemetry =>
      _$this._telemetry ??= CronResultRowBuilder();
  set telemetry(CronResultRowBuilder? telemetry) =>
      _$this._telemetry = telemetry;

  CronResultBuilder() {
    CronResult._defaults(this);
  }

  CronResultBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _recurringTransactions = $v.recurringTransactions?.toBuilder();
      _autoBudgets = $v.autoBudgets?.toBuilder();
      _telemetry = $v.telemetry?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(CronResult other) {
    _$v = other as _$CronResult;
  }

  @override
  void update(void Function(CronResultBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  CronResult build() => _build();

  _$CronResult _build() {
    _$CronResult _$result;
    try {
      _$result = _$v ??
          _$CronResult._(
            recurringTransactions: _recurringTransactions?.build(),
            autoBudgets: _autoBudgets?.build(),
            telemetry: _telemetry?.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'recurringTransactions';
        _recurringTransactions?.build();
        _$failedField = 'autoBudgets';
        _autoBudgets?.build();
        _$failedField = 'telemetry';
        _telemetry?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'CronResult', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
