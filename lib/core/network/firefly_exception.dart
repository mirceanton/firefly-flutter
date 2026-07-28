import 'package:dio/dio.dart';

/// A human-readable error surfaced from a Firefly III API call, extracted
/// from Dio's exception (Firefly error responses are JSON:API-ish and always
/// carry a top-level `message` field, regardless of the specific error type).
class FireflyException implements Exception {
  FireflyException(this.message, {this.statusCode});

  factory FireflyException.fromDioException(DioException e) {
    final statusCode = e.response?.statusCode;
    final data = e.response?.data;
    String? message;
    if (data is Map) {
      final raw = data['message'];
      if (raw is String && raw.isNotEmpty) {
        message = raw;
      }
    }
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        message ??= 'Connection to Firefly timed out.';
      case DioExceptionType.connectionError:
        message ??= 'Could not reach the Firefly instance. Check the URL.';
      case DioExceptionType.badCertificate:
        message ??= 'The Firefly instance has an invalid TLS certificate.';
      default:
        if (statusCode == 401) {
          message ??=
              'Authentication failed. Check your Personal Access Token.';
        } else if (statusCode == 404) {
          message ??= 'Not found.';
        }
        // type == unknown covers both a pre-request serialization failure
        // (see the generated *_api.dart methods' encode try/catch) and a
        // response deserialization failure — e.error is the original cause
        // in both cases and is far more useful here than e.message, which
        // Dio leaves generic for synthesized exceptions.
        message ??=
            e.error?.toString() ??
            e.message ??
            'Unexpected error talking to Firefly.';
    }
    return FireflyException(message, statusCode: statusCode);
  }

  final String message;
  final int? statusCode;

  @override
  String toString() => message;
}

/// True for failures that mean "couldn't reach the network/server", as
/// opposed to a real response the server sent back (validation error, 401,
/// 404, ...). Used to decide whether a failed create should go into the
/// offline queue (retry later) or be shown as an error (retrying won't help
/// without the user changing something).
bool isConnectivityError(DioException e) {
  switch (e.type) {
    case DioExceptionType.connectionTimeout:
    case DioExceptionType.sendTimeout:
    case DioExceptionType.receiveTimeout:
    case DioExceptionType.connectionError:
      return true;
    default:
      return false;
  }
}
