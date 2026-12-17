import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:skycast/data/provider/network/parts_and_exceptions/base_api_services.dart';
import 'package:skycast/data/provider/network/parts_and_exceptions/network_response.dart';
import 'package:skycast/utils/observers/dio_observer.dart';
import 'package:skycast/utils/exception/app_exception.dart';

class NetworkApiService extends BaseApiServices {
  new() {
    _dio.interceptors.add(dioObserver);
  }
  final _dio = Dio();

  @override
  /// Sends a GET request to the specified [url] with the given [headers] and
  /// [cancelToken].
  ///
  /// If a token is found in the shared preferences, it is added to the request
  /// headers as an 'Authorization' header with the value 'Bearer <token>'.
  /// The response is handled by the [responseStatus] method.
  /// If the response is successful, the method returns a [NetworkResponse] with
  /// the response data. If the response fails, the method returns a
  /// [NetworkResponse] with the error data.
  Future<NetworkResponse> getAPIResponse(
    String url,
    Map<String, dynamic> headers,
    CancelToken? cancelToken,
  ) async {
    try {
      final rowHeaders = await headersRequired();
      // ignore: omit_local_variable_types
      final Map<String, dynamic> requestHeaders =
          headers.isNotEmpty ? headers : {}
            ..addAll(rowHeaders);

      // ignore: inference_failure_on_function_invocation
      final response = await _dio.get(
        url,
        cancelToken: cancelToken,
        options: Options(headers: requestHeaders),
      );
      final result = await responseStatus(response);

      if (result.$1 != null) {
        return ResponseSuccess(response: result.$1!);
      }
      return result.$2!;
    } on DioException catch (e) {
      return await _handleDioError(e);
    }
  }

  /// Generates and returns a map of headers required for network requests.
  ///
  /// This method retrieves the `X-TERMINAL` and `accessToken` values from
  /// shared preferences and includes them in the returned map.
  ///
  /// Returns:
  ///   A `Future` that resolves to a `Map<String, dynamic>` containing the
  ///   headers for the network request.
  ///
  Future<Map<String, dynamic>> headersRequired() async {
    return {
      'Accept': 'application/json',
      'Content-Type': 'application/json',
    };
  }

  @override
  /// Sends a PUT request to the specified URL with the given data and headers.
  ///
  /// This method uses the Dio package to send a PUT request to the provided [url].
  /// The [data] parameter contains any data to be sent in the request body.
  /// The [headers] parameter contains any additional headers to be included in the request.
  /// The [cancelToken] parameter can be used to cancel the request if needed.
  /// If a token is found in the shared preferences, it is added to the request headers as an
  /// 'Authorization' header with the value 'Bearer <token>'.
  /// The response is handled by the [responseStatus] method.
  /// If the response is successful, the method returns a [NetworkResponse] with the response
  /// data. If the response fails, the method returns a [NetworkResponse] with the error data.
  Future<NetworkResponse> putAPIResponse({
    required String url,
    required Map<String, dynamic> data,
    Map<String, dynamic> headers = const {},
    CancelToken? cancelToken,
  }) async {
    try {
      final rowHeaders = await headersRequired();

      // ignore: omit_local_variable_types
      final Map<String, dynamic> requestHeaders =
          headers.isNotEmpty ? headers : {}
            ..addAll(rowHeaders);
      final processData = await compute(jsonEncode, data);

      // ignore: inference_failure_on_function_invocation
      final response = await _dio.put(
        url,
        data: processData,
        cancelToken: cancelToken,
        options: Options(headers: requestHeaders),
      );
      final result = await responseStatus(response);
      if (result.$1 != null) {
        return ResponseSuccess(response: result.$1!);
      }
      return result.$2!;
    } on DioException catch (e) {
      return await _handleDioError(e);
    }
  }

  @override
  /// Sends a POST request to the specified URL with the given data and headers.
  ///
  /// This method uses the Dio package to send a POST request to the provided [url].
  /// The [data] parameter contains any data to be sent in the request body.
  /// The [headers] parameter contains any additional headers to be included in the request.
  /// The [cancelToken] parameter can be used to cancel the request if needed.
  /// If a token is found in the shared preferences, it is added to the request headers as an
  /// 'Authorization' header with the value 'Bearer <token>'.
  /// The response is handled by the [responseStatus] method.
  /// If the response is successful, the method returns a [NetworkResponse] with the response
  /// data. If the response fails, the method returns a [NetworkResponse] with the error data.
  Future<NetworkResponse> postAPIResponse(
    String url,
    Map<String, dynamic> data,
    Map<String, dynamic> headers,
    CancelToken? cancelToken,
  ) async {
    try {
      final rowHeaders = await headersRequired();
      // ignore: omit_local_variable_types
      final Map<String, dynamic> requestHeaders =
          headers.isNotEmpty ? headers : {}
            ..addAll(rowHeaders);
      final processData = await compute(jsonEncode, data);

      // ignore: inference_failure_on_function_invocation
      final response = await _dio.post(
        url,
        data: processData,
        cancelToken: cancelToken,
        options: Options(headers: requestHeaders),
      );
      final result = await responseStatus(response);
      if (result.$1 != null) {
        return ResponseSuccess(response: result.$1!);
      }
      return result.$2!;
    } on DioException catch (e) {
      return await _handleDioError(e);
    }
  }

  @override
  /// Sends a DELETE request to the specified [url] with the given [data] and [headers].
  ///
  /// The [cancelToken] parameter can be used to cancel the request if needed.
  /// If a token is found in the shared preferences, it is added to the request headers as an
  /// 'Authorization' header with the value 'Bearer <token>'.
  /// The response is handled by the [responseStatus] method.
  /// If the response is successful, the method returns a [NetworkResponse] with the response
  /// data. If the response fails, the method returns a [NetworkResponse] with the error data.
  Future<NetworkResponse> deleteAPIResponse(
    String url,
    Map<String, dynamic> data,
    Map<String, dynamic> headers,
    CancelToken? cancelToken,
  ) async {
    try {
      final rowHeaders = await headersRequired();
      // ignore: omit_local_variable_types
      final Map<String, dynamic> requestHeaders =
          headers.isNotEmpty ? headers : {}
            ..addAll(rowHeaders);
      final processData = await compute(jsonEncode, data);
      // ignore: inference_failure_on_function_invocation
      final response = await _dio.delete(
        url,
        data: processData,
        cancelToken: cancelToken,
        options: Options(headers: requestHeaders),
      );
      final result = await responseStatus(response);
      if (result.$1 != null) {
        return ResponseSuccess(response: result.$1!);
      }
      return result.$2!;
    } on DioException catch (e) {
      return await _handleDioError(e);
    }
  }

  /// Handles the response status code and returns a tuple containing
  /// a [Response] or null, and a [ResponseFail] or null.
  ///
  /// The method handles the following status codes:
  ///
  /// - 401: Clears the shared preferences and navigates to the login route.
  ///        Returns a [ResponseFail] with type 'sessionEXP' and message "session expired".
  /// - 500: Returns a [ResponseFail] with type '500' and message "SERVER NOT RESPONDING".
  /// - 404: Returns a [ResponseFail] with type '404' and message "404 Not Found".
  /// - Any other status code: Returns a tuple with the original [Response] and null.
  // ignore: strict_raw_type
  Future<(Response? res, ResponseFail? fail)> responseStatus(
    // ignore: strict_raw_type
    Response response,
  ) async {
    switch (response.statusCode) {
      case 401:
        return (
          null,
          ResponseFail(
            type: 'sessionEXP',
            message: AppException('session expired', 'network error'),
            response: response,
          ),
        );
      case 500:
        return (
          null,
          ResponseFail(
            type: '500',
            message: AppException('SERVER NOT RESPONDING', 'network error'),
            response: response,
          ),
        );
      case 404:
        return (
          null,
          ResponseFail(
            type: '404',
            message: AppException(
              NetworkErrorMessages.notFound,
              'network error',
            ),
            response: response,
          ),
        );
      default:
        return (response, null);
    }
  }

  /// Handles Dio exceptions and returns a [ResponseFail] with an appropriate
  /// error type and message.
  ///
  /// This method evaluates the type of [DioException] and maps it to a specific
  /// error type and message that can be displayed to the user. The possible error
  /// types are:
  ///
  /// - "TIMEOUT": The request timed out.
  /// - "404": The request returned a 404 status code.
  /// - "sessionEXP": The request returned a 401 status code.
  /// - "CANCELLED": The request was cancelled.
  /// - "INTERNET_ISSUE": The request failed due to an internet connectivity issue.
  /// - "STR": The request failed due to an unexpected error.
  ///
  /// The method returns a [ResponseFail] containing the error type, message,
  /// and the original response (if available).

  Future<ResponseFail> _handleDioError(DioException e) async {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return ResponseFail(
          message: NetworkException(NetworkErrorMessages.timeout),
          type: 'TIMEOUT',
          response: e.response,
        );
      case DioExceptionType.badResponse:
        if (e.response?.statusCode == 404) {
          return ResponseFail(
            message: AppException(
              NetworkErrorMessages.notFound,
              'network error',
            ),
            type: '404',
            response: e.response,
          );
        } else if (e.response?.statusCode == 401) {
          return ResponseFail(
            response: e.response,
            message: AppException(
              NetworkErrorMessages.sessionExpired,
              'network error',
            ),
            type: 'sessionEXP',
          );
        } else {
          return ResponseFail(
            response: e.response,
            message: AppException(
              NetworkErrorMessages.serverError,
              'network error',
            ),
            type: 'STR',
          );
        }
      case DioExceptionType.cancel:
        return ResponseFail(
          response: e.response,
          message: AppException(
            NetworkErrorMessages.cancelled,
            'network error',
          ),
          type: 'CANCELLED',
        );

      case DioExceptionType.connectionError:
        return ResponseFail(
          response: e.response,
          message: NetworkException(NetworkErrorMessages.noInternet),
          type: 'INTERNET_ISSUE',
        );

      case DioExceptionType.unknown:
      // ignore: no_default_cases
      default:
        // A socket failure (DNS lookup, unreachable host) is a connectivity
        // problem even when Dio reports it as an unknown error.
        if (e.error is SocketException) {
          return ResponseFail(
            response: e.response,
            message: NetworkException(NetworkErrorMessages.noInternet),
            type: 'INTERNET_ISSUE',
          );
        }
        return ResponseFail(
          message: AppException(NetworkErrorMessages.unknown, 'network error'),
          type: 'STR',
          response: e.response,
        );
    }
  }
}
