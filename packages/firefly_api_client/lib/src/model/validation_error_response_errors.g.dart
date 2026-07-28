// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'validation_error_response_errors.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ValidationErrorResponseErrors extends ValidationErrorResponseErrors {
  @override
  final BuiltList<String>? email;
  @override
  final BuiltList<String>? force;
  @override
  final BuiltList<String>? blocked;
  @override
  final BuiltList<String>? field;
  @override
  final BuiltList<String>? role;
  @override
  final BuiltList<String>? blockedCode;
  @override
  final BuiltList<String>? name;
  @override
  final BuiltList<String>? type;
  @override
  final BuiltList<String>? iban;
  @override
  final BuiltList<String>? start;
  @override
  final BuiltList<String>? end;
  @override
  final BuiltList<String>? date;

  factory _$ValidationErrorResponseErrors(
          [void Function(ValidationErrorResponseErrorsBuilder)? updates]) =>
      (ValidationErrorResponseErrorsBuilder()..update(updates))._build();

  _$ValidationErrorResponseErrors._(
      {this.email,
      this.force,
      this.blocked,
      this.field,
      this.role,
      this.blockedCode,
      this.name,
      this.type,
      this.iban,
      this.start,
      this.end,
      this.date})
      : super._();
  @override
  ValidationErrorResponseErrors rebuild(
          void Function(ValidationErrorResponseErrorsBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ValidationErrorResponseErrorsBuilder toBuilder() =>
      ValidationErrorResponseErrorsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ValidationErrorResponseErrors &&
        email == other.email &&
        force == other.force &&
        blocked == other.blocked &&
        field == other.field &&
        role == other.role &&
        blockedCode == other.blockedCode &&
        name == other.name &&
        type == other.type &&
        iban == other.iban &&
        start == other.start &&
        end == other.end &&
        date == other.date;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, email.hashCode);
    _$hash = $jc(_$hash, force.hashCode);
    _$hash = $jc(_$hash, blocked.hashCode);
    _$hash = $jc(_$hash, field.hashCode);
    _$hash = $jc(_$hash, role.hashCode);
    _$hash = $jc(_$hash, blockedCode.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, type.hashCode);
    _$hash = $jc(_$hash, iban.hashCode);
    _$hash = $jc(_$hash, start.hashCode);
    _$hash = $jc(_$hash, end.hashCode);
    _$hash = $jc(_$hash, date.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ValidationErrorResponseErrors')
          ..add('email', email)
          ..add('force', force)
          ..add('blocked', blocked)
          ..add('field', field)
          ..add('role', role)
          ..add('blockedCode', blockedCode)
          ..add('name', name)
          ..add('type', type)
          ..add('iban', iban)
          ..add('start', start)
          ..add('end', end)
          ..add('date', date))
        .toString();
  }
}

class ValidationErrorResponseErrorsBuilder
    implements
        Builder<ValidationErrorResponseErrors,
            ValidationErrorResponseErrorsBuilder> {
  _$ValidationErrorResponseErrors? _$v;

  ListBuilder<String>? _email;
  ListBuilder<String> get email => _$this._email ??= ListBuilder<String>();
  set email(ListBuilder<String>? email) => _$this._email = email;

  ListBuilder<String>? _force;
  ListBuilder<String> get force => _$this._force ??= ListBuilder<String>();
  set force(ListBuilder<String>? force) => _$this._force = force;

  ListBuilder<String>? _blocked;
  ListBuilder<String> get blocked => _$this._blocked ??= ListBuilder<String>();
  set blocked(ListBuilder<String>? blocked) => _$this._blocked = blocked;

  ListBuilder<String>? _field;
  ListBuilder<String> get field => _$this._field ??= ListBuilder<String>();
  set field(ListBuilder<String>? field) => _$this._field = field;

  ListBuilder<String>? _role;
  ListBuilder<String> get role => _$this._role ??= ListBuilder<String>();
  set role(ListBuilder<String>? role) => _$this._role = role;

  ListBuilder<String>? _blockedCode;
  ListBuilder<String> get blockedCode =>
      _$this._blockedCode ??= ListBuilder<String>();
  set blockedCode(ListBuilder<String>? blockedCode) =>
      _$this._blockedCode = blockedCode;

  ListBuilder<String>? _name;
  ListBuilder<String> get name => _$this._name ??= ListBuilder<String>();
  set name(ListBuilder<String>? name) => _$this._name = name;

  ListBuilder<String>? _type;
  ListBuilder<String> get type => _$this._type ??= ListBuilder<String>();
  set type(ListBuilder<String>? type) => _$this._type = type;

  ListBuilder<String>? _iban;
  ListBuilder<String> get iban => _$this._iban ??= ListBuilder<String>();
  set iban(ListBuilder<String>? iban) => _$this._iban = iban;

  ListBuilder<String>? _start;
  ListBuilder<String> get start => _$this._start ??= ListBuilder<String>();
  set start(ListBuilder<String>? start) => _$this._start = start;

  ListBuilder<String>? _end;
  ListBuilder<String> get end => _$this._end ??= ListBuilder<String>();
  set end(ListBuilder<String>? end) => _$this._end = end;

  ListBuilder<String>? _date;
  ListBuilder<String> get date => _$this._date ??= ListBuilder<String>();
  set date(ListBuilder<String>? date) => _$this._date = date;

  ValidationErrorResponseErrorsBuilder() {
    ValidationErrorResponseErrors._defaults(this);
  }

  ValidationErrorResponseErrorsBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _email = $v.email?.toBuilder();
      _force = $v.force?.toBuilder();
      _blocked = $v.blocked?.toBuilder();
      _field = $v.field?.toBuilder();
      _role = $v.role?.toBuilder();
      _blockedCode = $v.blockedCode?.toBuilder();
      _name = $v.name?.toBuilder();
      _type = $v.type?.toBuilder();
      _iban = $v.iban?.toBuilder();
      _start = $v.start?.toBuilder();
      _end = $v.end?.toBuilder();
      _date = $v.date?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ValidationErrorResponseErrors other) {
    _$v = other as _$ValidationErrorResponseErrors;
  }

  @override
  void update(void Function(ValidationErrorResponseErrorsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ValidationErrorResponseErrors build() => _build();

  _$ValidationErrorResponseErrors _build() {
    _$ValidationErrorResponseErrors _$result;
    try {
      _$result = _$v ??
          _$ValidationErrorResponseErrors._(
            email: _email?.build(),
            force: _force?.build(),
            blocked: _blocked?.build(),
            field: _field?.build(),
            role: _role?.build(),
            blockedCode: _blockedCode?.build(),
            name: _name?.build(),
            type: _type?.build(),
            iban: _iban?.build(),
            start: _start?.build(),
            end: _end?.build(),
            date: _date?.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'email';
        _email?.build();
        _$failedField = 'force';
        _force?.build();
        _$failedField = 'blocked';
        _blocked?.build();
        _$failedField = 'field';
        _field?.build();
        _$failedField = 'role';
        _role?.build();
        _$failedField = 'blockedCode';
        _blockedCode?.build();
        _$failedField = 'name';
        _name?.build();
        _$failedField = 'type';
        _type?.build();
        _$failedField = 'iban';
        _iban?.build();
        _$failedField = 'start';
        _start?.build();
        _$failedField = 'end';
        _end?.build();
        _$failedField = 'date';
        _date?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'ValidationErrorResponseErrors', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
