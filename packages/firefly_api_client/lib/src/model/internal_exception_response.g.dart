// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'internal_exception_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$InternalExceptionResponse extends InternalExceptionResponse {
  @override
  final String? message;
  @override
  final String? exception;

  factory _$InternalExceptionResponse(
          [void Function(InternalExceptionResponseBuilder)? updates]) =>
      (InternalExceptionResponseBuilder()..update(updates))._build();

  _$InternalExceptionResponse._({this.message, this.exception}) : super._();
  @override
  InternalExceptionResponse rebuild(
          void Function(InternalExceptionResponseBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  InternalExceptionResponseBuilder toBuilder() =>
      InternalExceptionResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is InternalExceptionResponse &&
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
    return (newBuiltValueToStringHelper(r'InternalExceptionResponse')
          ..add('message', message)
          ..add('exception', exception))
        .toString();
  }
}

class InternalExceptionResponseBuilder
    implements
        Builder<InternalExceptionResponse, InternalExceptionResponseBuilder> {
  _$InternalExceptionResponse? _$v;

  String? _message;
  String? get message => _$this._message;
  set message(String? message) => _$this._message = message;

  String? _exception;
  String? get exception => _$this._exception;
  set exception(String? exception) => _$this._exception = exception;

  InternalExceptionResponseBuilder() {
    InternalExceptionResponse._defaults(this);
  }

  InternalExceptionResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _message = $v.message;
      _exception = $v.exception;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(InternalExceptionResponse other) {
    _$v = other as _$InternalExceptionResponse;
  }

  @override
  void update(void Function(InternalExceptionResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  InternalExceptionResponse build() => _build();

  _$InternalExceptionResponse _build() {
    final _$result = _$v ??
        _$InternalExceptionResponse._(
          message: message,
          exception: exception,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
