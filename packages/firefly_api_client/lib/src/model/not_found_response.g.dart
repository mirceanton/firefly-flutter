// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'not_found_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$NotFoundResponse extends NotFoundResponse {
  @override
  final String? message;
  @override
  final String? exception;

  factory _$NotFoundResponse(
          [void Function(NotFoundResponseBuilder)? updates]) =>
      (NotFoundResponseBuilder()..update(updates))._build();

  _$NotFoundResponse._({this.message, this.exception}) : super._();
  @override
  NotFoundResponse rebuild(void Function(NotFoundResponseBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  NotFoundResponseBuilder toBuilder() =>
      NotFoundResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is NotFoundResponse &&
        message == other.message &&
        exception == other.exception;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, message.hashCode);
    _$hash = $jc(_$hash, exception.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'NotFoundResponse')
          ..add('message', message)
          ..add('exception', exception))
        .toString();
  }
}

class NotFoundResponseBuilder
    implements Builder<NotFoundResponse, NotFoundResponseBuilder> {
  _$NotFoundResponse? _$v;

  String? _message;
  String? get message => _$this._message;
  set message(String? message) => _$this._message = message;

  String? _exception;
  String? get exception => _$this._exception;
  set exception(String? exception) => _$this._exception = exception;

  NotFoundResponseBuilder() {
    NotFoundResponse._defaults(this);
  }

  NotFoundResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _message = $v.message;
      _exception = $v.exception;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(NotFoundResponse other) {
    _$v = other as _$NotFoundResponse;
  }

  @override
  void update(void Function(NotFoundResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  NotFoundResponse build() => _build();

  _$NotFoundResponse _build() {
    final _$result = _$v ??
        _$NotFoundResponse._(
          message: message,
          exception: exception,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
