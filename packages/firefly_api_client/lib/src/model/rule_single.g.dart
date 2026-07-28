// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rule_single.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$RuleSingle extends RuleSingle {
  @override
  final RuleRead data;

  factory _$RuleSingle([void Function(RuleSingleBuilder)? updates]) =>
      (RuleSingleBuilder()..update(updates))._build();

  _$RuleSingle._({required this.data}) : super._();
  @override
  RuleSingle rebuild(void Function(RuleSingleBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  RuleSingleBuilder toBuilder() => RuleSingleBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is RuleSingle && data == other.data;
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
    return (newBuiltValueToStringHelper(r'RuleSingle')..add('data', data))
        .toString();
  }
}

class RuleSingleBuilder implements Builder<RuleSingle, RuleSingleBuilder> {
  _$RuleSingle? _$v;

  RuleReadBuilder? _data;
  RuleReadBuilder get data => _$this._data ??= RuleReadBuilder();
  set data(RuleReadBuilder? data) => _$this._data = data;

  RuleSingleBuilder() {
    RuleSingle._defaults(this);
  }

  RuleSingleBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _data = $v.data.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(RuleSingle other) {
    _$v = other as _$RuleSingle;
  }

  @override
  void update(void Function(RuleSingleBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  RuleSingle build() => _build();

  _$RuleSingle _build() {
    _$RuleSingle _$result;
    try {
      _$result = _$v ??
          _$RuleSingle._(
            data: data.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'data';
        data.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'RuleSingle', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
