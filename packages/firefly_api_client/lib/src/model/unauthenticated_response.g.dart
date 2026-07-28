// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'unauthenticated_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$UnauthenticatedResponse extends UnauthenticatedResponse {
  @override
  final String? message;
  @override
  final String? exception;

  factory _$UnauthenticatedResponse(
          [void Function(UnauthenticatedResponseBuilder)? updates]) =>
      (UnauthenticatedResponseBuilder()..update(updates))._build();

  _$UnauthenticatedResponse._({this.message, this.exception}) : super._();
  @override
  UnauthenticatedResponse rebuild(
          void Function(UnauthenticatedResponseBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  UnauthenticatedResponseBuilder toBuilder() =>
      UnauthenticatedResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is UnauthenticatedResponse &&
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
    return (newBuiltValueToStringHelper(r'UnauthenticatedResponse')
          ..add('message', message)
          ..add('exception', exception))
        .toString();
  }
}

class UnauthenticatedResponseBuilder
    implements
        Builder<UnauthenticatedResponse, UnauthenticatedResponseBuilder> {
  _$UnauthenticatedResponse? _$v;

  String? _message;
  String? get message => _$this._message;
  set message(String? message) => _$this._message = message;

  String? _exception;
  String? get exception => _$this._exception;
  set exception(String? exception) => _$this._exception = exception;

  UnauthenticatedResponseBuilder() {
    UnauthenticatedResponse._defaults(this);
  }

  UnauthenticatedResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _message = $v.message;
      _exception = $v.exception;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(UnauthenticatedResponse other) {
    _$v = other as _$UnauthenticatedResponse;
  }

  @override
  void update(void Function(UnauthenticatedResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  UnauthenticatedResponse build() => _build();

  _$UnauthenticatedResponse _build() {
    final _$result = _$v ??
        _$UnauthenticatedResponse._(
          message: message,
          exception: exception,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
