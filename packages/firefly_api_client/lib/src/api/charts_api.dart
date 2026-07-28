//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

import 'dart:async';

import 'package:built_value/json_object.dart';
import 'package:built_value/serializer.dart';
import 'package:dio/dio.dart';

import 'package:built_collection/built_collection.dart';
import 'package:firefly_api_client/src/api_util.dart';
import 'package:firefly_api_client/src/model/bad_request_response.dart';
import 'package:firefly_api_client/src/model/chart_data_set.dart';
import 'package:firefly_api_client/src/model/date.dart';
import 'package:firefly_api_client/src/model/internal_exception_response.dart';
import 'package:firefly_api_client/src/model/not_found_response.dart';
import 'package:firefly_api_client/src/model/unauthenticated_response.dart';
import 'package:firefly_api_client/src/model/validation_error_response.dart';

class ChartsApi {

  final Dio _dio;

  final Serializers _serializers;

  const ChartsApi(this._dio, this._serializers);

  /// Dashboard chart with asset account balance information.
  /// This endpoint returns the data required to generate a chart with basic asset account balance information. This is used on the dashboard. 
  ///
  /// Parameters:
  /// * [start] - A date formatted YYYY-MM-DD. 
  /// * [end] - A date formatted YYYY-MM-DD. 
  /// * [xTraceId] - Unique identifier associated with this request.
  /// * [period] - Optional period to group the data by. If not provided, it will default to '1M' or whatever is deemed relevant for the range provided.  If you want to know which periods are available, see the enums or get the configuration value: `GET /api/v1/configuration/firefly.valid_view_ranges` 
  /// * [preselected] - Optional set of preselected accounts to limit the chart to. This may be easier than submitting all asset accounts manually, for example. If you want to know which selection are available, see the enums here or get the configuration value: `GET /api/v1/configuration/firefly.preselected_accounts`  - `empty`: do not do a pre-selection - `all`: select all asset and all liability accounts - `assets`: select all asset accounts - `liabilities`: select all liability accounts  If no accounts are found, the user's \"frontpage accounts\" preference will be used. If that is empty, all asset accounts will be used. 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [BuiltList<ChartDataSet>] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<BuiltList<ChartDataSet>>> getChartAccountOverview({ 
    required Date start,
    required Date end,
    String? xTraceId,
    String? period,
    String? preselected,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/v1/chart/account/overview';
    final _options = Options(
      method: r'GET',
      headers: <String, dynamic>{
        if (xTraceId != null) r'X-Trace-Id': xTraceId,
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[
          {
            'type': 'oauth2',
            'name': 'firefly_iii_auth',
          },{
            'type': 'http',
            'scheme': 'bearer',
            'name': 'local_bearer_auth',
          },
        ],
        ...?extra,
      },
      validateStatus: validateStatus,
    );

    final _queryParameters = <String, dynamic>{
      r'start': encodeQueryParameter(_serializers, start, const FullType(Date)),
      r'end': encodeQueryParameter(_serializers, end, const FullType(Date)),
      if (period != null) r'period': encodeQueryParameter(_serializers, period, const FullType(String)),
      if (preselected != null) r'preselected': encodeQueryParameter(_serializers, preselected, const FullType(String)),
    };

    final _response = await _dio.request<Object>(
      _path,
      options: _options,
      queryParameters: _queryParameters,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    BuiltList<ChartDataSet>? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(BuiltList, [FullType(ChartDataSet)]),
      ) as BuiltList<ChartDataSet>;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<BuiltList<ChartDataSet>>(
      data: _responseData,
      headers: _response.headers,
      isRedirect: _response.isRedirect,
      requestOptions: _response.requestOptions,
      redirects: _response.redirects,
      statusCode: _response.statusCode,
      statusMessage: _response.statusMessage,
      extra: _response.extra,
    );
  }

  /// Dashboard chart with balance information.
  /// This endpoint returns the data required to generate a chart with balance information. 
  ///
  /// Parameters:
  /// * [start] - A date formatted YYYY-MM-DD. 
  /// * [end] - A date formatted YYYY-MM-DD. 
  /// * [xTraceId] - Unique identifier associated with this request.
  /// * [period] - Optional period to group the data by. If not provided, it will default to '1M' or whatever is deemed relevant for the range provided.  If you want to know which periods are available, see the enums or get the configuration value: `GET /api/v1/configuration/firefly.valid_view_ranges` 
  /// * [preselected] - Optional set of preselected accounts to limit the chart to. This may be easier than submitting all asset accounts manually, for example. If you want to know which selection are available, see the enums here or get the configuration value: `GET /api/v1/configuration/firefly.preselected_accounts`  - `empty`: do not do a pre-selection - `all`: select all asset and all liability accounts - `assets`: select all asset accounts - `liabilities`: select all liability accounts  If no accounts are found, the user's \"frontpage accounts\" preference will be used. If that is empty, all asset accounts will be used. 
  /// * [accountsLeftSquareBracketRightSquareBracket] - Limit the chart to these asset accounts or liabilities. Only asset accounts and liabilities will be accepted. Other types will be silently dropped.  This list of accounts will be OVERRULED by the `preselected` parameter. 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [BuiltList<ChartDataSet>] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<BuiltList<ChartDataSet>>> getChartBalance({ 
    required Date start,
    required Date end,
    String? xTraceId,
    String? period,
    String? preselected,
    BuiltList<int>? accountsLeftSquareBracketRightSquareBracket,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/v1/chart/balance/balance';
    final _options = Options(
      method: r'GET',
      headers: <String, dynamic>{
        if (xTraceId != null) r'X-Trace-Id': xTraceId,
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[
          {
            'type': 'oauth2',
            'name': 'firefly_iii_auth',
          },{
            'type': 'http',
            'scheme': 'bearer',
            'name': 'local_bearer_auth',
          },
        ],
        ...?extra,
      },
      validateStatus: validateStatus,
    );

    final _queryParameters = <String, dynamic>{
      r'start': encodeQueryParameter(_serializers, start, const FullType(Date)),
      r'end': encodeQueryParameter(_serializers, end, const FullType(Date)),
      if (period != null) r'period': encodeQueryParameter(_serializers, period, const FullType(String)),
      if (preselected != null) r'preselected': encodeQueryParameter(_serializers, preselected, const FullType(String)),
      if (accountsLeftSquareBracketRightSquareBracket != null) r'accounts[]': encodeCollectionQueryParameter<int>(_serializers, accountsLeftSquareBracketRightSquareBracket, const FullType(BuiltList, [FullType(int)]), format: ListFormat.multi,),
    };

    final _response = await _dio.request<Object>(
      _path,
      options: _options,
      queryParameters: _queryParameters,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    BuiltList<ChartDataSet>? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(BuiltList, [FullType(ChartDataSet)]),
      ) as BuiltList<ChartDataSet>;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<BuiltList<ChartDataSet>>(
      data: _responseData,
      headers: _response.headers,
      isRedirect: _response.isRedirect,
      requestOptions: _response.requestOptions,
      redirects: _response.redirects,
      statusCode: _response.statusCode,
      statusMessage: _response.statusMessage,
      extra: _response.extra,
    );
  }

  /// Dashboard chart with budget information.
  /// This endpoint returns the data required to generate a chart with basic budget information. 
  ///
  /// Parameters:
  /// * [start] - A date formatted YYYY-MM-DD. 
  /// * [end] - A date formatted YYYY-MM-DD. 
  /// * [xTraceId] - Unique identifier associated with this request.
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [BuiltList<ChartDataSet>] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<BuiltList<ChartDataSet>>> getChartBudgetOverview({ 
    required Date start,
    required Date end,
    String? xTraceId,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/v1/chart/budget/overview';
    final _options = Options(
      method: r'GET',
      headers: <String, dynamic>{
        if (xTraceId != null) r'X-Trace-Id': xTraceId,
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[
          {
            'type': 'oauth2',
            'name': 'firefly_iii_auth',
          },{
            'type': 'http',
            'scheme': 'bearer',
            'name': 'local_bearer_auth',
          },
        ],
        ...?extra,
      },
      validateStatus: validateStatus,
    );

    final _queryParameters = <String, dynamic>{
      r'start': encodeQueryParameter(_serializers, start, const FullType(Date)),
      r'end': encodeQueryParameter(_serializers, end, const FullType(Date)),
    };

    final _response = await _dio.request<Object>(
      _path,
      options: _options,
      queryParameters: _queryParameters,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    BuiltList<ChartDataSet>? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(BuiltList, [FullType(ChartDataSet)]),
      ) as BuiltList<ChartDataSet>;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<BuiltList<ChartDataSet>>(
      data: _responseData,
      headers: _response.headers,
      isRedirect: _response.isRedirect,
      requestOptions: _response.requestOptions,
      redirects: _response.redirects,
      statusCode: _response.statusCode,
      statusMessage: _response.statusMessage,
      extra: _response.extra,
    );
  }

  /// Dashboard chart with category information.
  /// This endpoint returns the data required to generate a chart with basic category information. 
  ///
  /// Parameters:
  /// * [start] - A date formatted YYYY-MM-DD. 
  /// * [end] - A date formatted YYYY-MM-DD. 
  /// * [xTraceId] - Unique identifier associated with this request.
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [BuiltList<ChartDataSet>] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<BuiltList<ChartDataSet>>> getChartCategoryOverview({ 
    required Date start,
    required Date end,
    String? xTraceId,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/v1/chart/category/overview';
    final _options = Options(
      method: r'GET',
      headers: <String, dynamic>{
        if (xTraceId != null) r'X-Trace-Id': xTraceId,
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[
          {
            'type': 'oauth2',
            'name': 'firefly_iii_auth',
          },{
            'type': 'http',
            'scheme': 'bearer',
            'name': 'local_bearer_auth',
          },
        ],
        ...?extra,
      },
      validateStatus: validateStatus,
    );

    final _queryParameters = <String, dynamic>{
      r'start': encodeQueryParameter(_serializers, start, const FullType(Date)),
      r'end': encodeQueryParameter(_serializers, end, const FullType(Date)),
    };

    final _response = await _dio.request<Object>(
      _path,
      options: _options,
      queryParameters: _queryParameters,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    BuiltList<ChartDataSet>? _responseData;

    try {
      final rawResponse = _response.data;
      _responseData = rawResponse == null ? null : _serializers.deserialize(
        rawResponse,
        specifiedType: const FullType(BuiltList, [FullType(ChartDataSet)]),
      ) as BuiltList<ChartDataSet>;

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<BuiltList<ChartDataSet>>(
      data: _responseData,
      headers: _response.headers,
      isRedirect: _response.isRedirect,
      requestOptions: _response.requestOptions,
      redirects: _response.redirects,
      statusCode: _response.statusCode,
      statusMessage: _response.statusMessage,
      extra: _response.extra,
    );
  }

}
