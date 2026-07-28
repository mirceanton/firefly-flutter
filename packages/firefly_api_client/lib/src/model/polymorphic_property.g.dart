// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'polymorphic_property.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$PolymorphicProperty extends PolymorphicProperty {
  @override
  final OneOf oneOf;

  factory _$PolymorphicProperty(
          [void Function(PolymorphicPropertyBuilder)? updates]) =>
      (PolymorphicPropertyBuilder()..update(updates))._build();

  _$PolymorphicProperty._({required this.oneOf}) : super._();
  @override
  PolymorphicProperty rebuild(
          void Function(PolymorphicPropertyBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  PolymorphicPropertyBuilder toBuilder() =>
      PolymorphicPropertyBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is PolymorphicProperty && oneOf == other.oneOf;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, oneOf.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'PolymorphicProperty')
          ..add('oneOf', oneOf))
        .toString();
  }
}

class PolymorphicPropertyBuilder
    implements Builder<PolymorphicProperty, PolymorphicPropertyBuilder> {
  _$PolymorphicProperty? _$v;

  OneOf? _oneOf;
  OneOf? get oneOf => _$this._oneOf;
  set oneOf(OneOf? oneOf) => _$this._oneOf = oneOf;

  PolymorphicPropertyBuilder() {
    PolymorphicProperty._defaults(this);
  }

  PolymorphicPropertyBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _oneOf = $v.oneOf;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(PolymorphicProperty other) {
    _$v = other as _$PolymorphicProperty;
  }

  @override
  void update(void Function(PolymorphicPropertyBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  PolymorphicProperty build() => _build();

  _$PolymorphicProperty _build() {
    final _$result = _$v ??
        _$PolymorphicProperty._(
          oneOf: BuiltValueNullFieldError.checkNotNull(
              oneOf, r'PolymorphicProperty', 'oneOf'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
