import 'package:dio/dio.dart';

import 'app_logger.dart';

/// Dio interceptor that logs every request, response, and error via [AppLogger].
///
/// - Request: method, full URL, headers (sanitized), query params, body (sanitized).
/// - Response: status code, response body (pretty JSON).
/// - Error: message, status code, response body, stack trace.
///
/// Sensitive fields (password, token, etc.) are masked in logs.
class NetworkLogInterceptor extends Interceptor {
  NetworkLogInterceptor({
    this.logRequest = true,
    this.logResponse = true,
    this.logError = true,
  });

  final bool logRequest;
  final bool logResponse;
  final bool logError;

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    if (logRequest && AppLogger.isEnabled) {
      final headers = options.headers.map((k, v) => MapEntry(k, v?.toString()));
      AppLogger.networkRequest(
        options.method,
        options.uri.toString(),
        headers: headers.isNotEmpty ? headers : null,
        queryParameters:
            options.queryParameters.isNotEmpty ? options.queryParameters : null,
        data: options.data,
      );
    }
    handler.next(options);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    if (logResponse && AppLogger.isEnabled) {
      final headers =
          response.headers.map.map((k, v) => MapEntry(k, v.join(',')));
      AppLogger.networkResponse(
        response.statusCode,
        response.data,
        headers: headers.isNotEmpty ? headers : null,
      );
    }
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (logError && AppLogger.isEnabled) {
      final statusCode = err.response?.statusCode;
      final body = err.response?.data;
      AppLogger.networkError(
        err.message ?? 'Unknown error',
        statusCode: statusCode,
        responseBody: body,
        error: err.error,
        stackTrace: err.stackTrace,
      );
    }
    handler.next(err);
  }
}
