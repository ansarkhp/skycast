import 'package:dio/dio.dart';
import 'package:skycast/utils/exception/app_exception.dart';

/// Abstract sealed class representing a network response.
sealed class NetworkResponse {
  /// Executes the appropriate callback based on the type of network response.
  ///
  /// This function evaluates the current instance of `NetworkResponse` and invokes
  /// the corresponding callback function depending on whether the response is a
  /// success or a failure.
  ///
  /// - [onSuccess] is called if the response is of type `ResponseSuccess`, passing
  ///   the `ResponseSuccess` instance to the callback.
  /// - [onFail] is called if the response is of type `ResponseFail`, passing the
  ///   `ResponseFail` instance to the callback.
  ///
  /// Returns the result of the invoked callback function.
  T match<T>({
    required T Function(ResponseSuccess success) onSuccess,
    required T Function(ResponseFail fail) onFail,
  }) {
    return switch (this) {
      final ResponseSuccess success => onSuccess(success),
      final ResponseFail fail => onFail(fail),
    };
  }
}

/// A subclass representing a successful network response.
class ResponseSuccess extends NetworkResponse {
  new({required this.response});
  final Response<dynamic> response;
}

/// A subclass representing a failed network response.
class ResponseFail extends NetworkResponse {
  new({required this.type, required this.message, this.response});
  final String type;
  final AppException message;
  final Response<dynamic>? response;
}
