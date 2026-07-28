// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bad_request_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$BadRequestResponse extends BadRequestResponse {
  @override
  final String? message;
  @override
  final String? exception;

  factory _$BadRequestResponse(
          [void Function(BadRequestResponseBuilder)? updates]) =>
      (BadRequestResponseBuilder()..update(updates))._build();

  _$BadRequestResponse._({this.message, this.exception}) : super._();
  @override
  BadRequestResponse rebuild(
          void Function(BadRequestResponseBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  BadRequestResponseBuilder toBuilder() =>
      BadRequestResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is BadRequestResponse &&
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
    return (newBuiltValueToStringHelper(r'BadRequestResponse')
          ..add('message', message)
          ..add('exception', exception))
        .toString();
  }
}

class BadRequestResponseBuilder
    implements Builder<BadRequestResponse, BadRequestResponseBuilder> {
  _$BadRequestResponse? _$v;

  String? _message;
  String? get message => _$this._message;
  set message(String? message) => _$this._message = message;

  String? _exception;
  String? get exception => _$this._exception;
  set exception(String? exception) => _$this._exception = exception;

  BadRequestResponseBuilder() {
    BadRequestResponse._defaults(this);
  }

  BadRequestResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _message = $v.message;
      _exception = $v.exception;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(BadRequestResponse other) {
    _$v = other as _$BadRequestResponse;
  }

  @override
  void update(void Function(BadRequestResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  BadRequestResponse build() => _build();

  _$BadRequestResponse _build() {
    final _$result = _$v ??
        _$BadRequestResponse._(
          message: message,
          exception: exception,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
