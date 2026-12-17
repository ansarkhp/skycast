// ignore_for_file: document_ignores

import 'package:dio/dio.dart' show FormData, InterceptorsWrapper;
import 'package:skycast/utils/logging/logging.dart';

InterceptorsWrapper dioObserver = InterceptorsWrapper(
  onRequest: (options, handler) {
    _log(
      // ignore: lines_longer_than_80_chars
      'REQUEST[${options.method}] => PATH: ${options.path} => REQUEST HEADERS: ${options.headers}',
    );
    if (options.data != null) {
      _log(
        options.data is FormData
            ? 'REQUEST[${options.method}] => PATH: ${options.path} => REQUEST BODY: FormData fields: ${(options.data as FormData).fields}, files: ${(options.data as FormData).files}'
            : 'REQUEST[${options.method}] => PATH: ${options.path} => REQUEST BODY: ${options.data}',
      );
    }
    return handler.next(options);
  },
  onResponse: (response, handler) {
    _log(
      // ignore: lines_longer_than_80_chars
      'RESPONSE[${response.statusCode}] => PATH: ${response.requestOptions.path} => RESPONSE: ${response.data}',
    );
    return handler.next(response);
  },
  onError: (e, handler) {
    _logError(
      'ERROR[${e.response?.statusCode}] => PATH: ${e.requestOptions.path}',
      e.error,
      e.stackTrace,
    );
    return handler.next(e);
  },
);

void _log(String message) {
  if (const bool.fromEnvironment('dioLogger')) {
    Logger.logDebug(title: 'dio', message: message);
  }
}

void _logError(String message, Object? error, StackTrace? stackTrace) {
  if (const bool.fromEnvironment('dioLogger')) {
    Logger.logError(message, error: error, stackTrace: stackTrace);
  }
}
