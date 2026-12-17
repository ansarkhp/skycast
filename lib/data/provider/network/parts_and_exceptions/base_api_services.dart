import 'package:dio/dio.dart';
import 'package:skycast/data/provider/network/parts_and_exceptions/network_response.dart';

abstract class BaseApiServices {
  Future<NetworkResponse> getAPIResponse(
    String url,
    Map<String, dynamic> headers,
    CancelToken? cancelToken,
  );
  Future<NetworkResponse> postAPIResponse(
    String url,
    Map<String, dynamic> data,
    Map<String, dynamic> headers,
    CancelToken? cancelToken,
  );
  Future<NetworkResponse> putAPIResponse({
    required String url,
    required Map<String, dynamic> data,
    Map<String, dynamic> headers = const {},
    CancelToken? cancelToken,
  });
  Future<NetworkResponse> deleteAPIResponse(
    String url,
    Map<String, dynamic> data,
    Map<String, dynamic> headers,
    CancelToken? cancelToken,
  );
}

abstract class BaseEftApiServices {
  Future<NetworkResponse> getAPIResponse(
    String url, {
    Map<String, dynamic> headers = const {},
    CancelToken? cancelToken,
  });
  Future<NetworkResponse> postAPIResponse(
    String url, {
    Map<String, dynamic> headers = const {},
    Map<String, dynamic> data = const {},
    CancelToken? cancelToken,
  });
  Future<NetworkResponse> putAPIResponse(
    String url, {
    Map<String, dynamic> data = const {},
    Map<String, dynamic> headers = const {},
    CancelToken? cancelToken,
  });
  Future<NetworkResponse> deleteAPIResponse(
    String url, {
    Map<String, dynamic> data = const {},
    Map<String, dynamic> headers = const {},
    CancelToken? cancelToken,
  });
}
