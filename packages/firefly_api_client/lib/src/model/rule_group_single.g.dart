// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rule_group_single.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$RuleGroupSingle extends RuleGroupSingle {
  @override
  final RuleGroupRead data;

  factory _$RuleGroupSingle([void Function(RuleGroupSingleBuilder)? updates]) =>
      (RuleGroupSingleBuilder()..update(updates))._build();

  _$RuleGroupSingle._({required this.data}) : super._();
  @override
  RuleGroupSingle rebuild(void Function(RuleGroupSingleBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  RuleGroupSingleBuilder toBuilder() => RuleGroupSingleBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is RuleGroupSingle && data == other.data;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, data.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'RuleGroupSingle')..add('data', data))
        .toString();
  }
}

class RuleGroupSingleBuilder
    implements Builder<RuleGroupSingle, RuleGroupSingleBuilder> {
  _$RuleGroupSingle? _$v;

  RuleGroupReadBuilder? _data;
  RuleGroupReadBuilder get data => _$this._data ??= RuleGroupReadBuilder();
  set data(RuleGroupReadBuilder? data) => _$this._data = data;

  RuleGroupSingleBuilder() {
    RuleGroupSingle._defaults(this);
  }

  RuleGroupSingleBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _data = $v.data.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(RuleGroupSingle other) {
    _$v = other as _$RuleGroupSingle;
  }

  @override
  void update(void Function(RuleGroupSingleBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  RuleGroupSingle build() => _build();

  _$RuleGroupSingle _build() {
    _$RuleGroupSingle _$result;
    try {
      _$result = _$v ??
          _$RuleGroupSingle._(
            data: data.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'data';
        data.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'RuleGroupSingle', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
