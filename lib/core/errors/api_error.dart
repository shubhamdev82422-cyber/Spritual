/// API Error Class
class ApiError {
  final String message;
  final String? code;
  final int? statusCode;
  final dynamic details;

  ApiError({
    required this.message,
    this.code,
    this.statusCode,
    this.details,
  });

  factory ApiError.fromJson(Map<String, dynamic> json) {
    final errorObj = json['error'];
    final code = errorObj is Map ? errorObj['code'] as String? : null;
    final details = errorObj is Map ? errorObj['details'] : null;
    return ApiError(
      message: json['message']?.toString() ?? 'An error occurred',
      code: code?.toString(),
      statusCode: json['statusCode'] as int?,
      details: details,
    );
  }

  factory ApiError.fromDioError(dynamic e) {
    try {
      final response = e.response;
      if (response != null) {
        final data = response.data;
        if (data is Map<String, dynamic>) {
          return ApiError.fromJson(data);
        }
        if (data != null) {
          return ApiError(
            message: data.toString(),
            statusCode: response.statusCode,
          );
        }
      }
      final msg = e.message?.toString() ?? e.toString();
      if (msg.isNotEmpty && msg != 'null') {
        return ApiError(message: msg, statusCode: 0);
      }
    } catch (_) {}
    return ApiError(message: 'Network error occurred');
  }

  @override
  String toString() => message;
}

/// Error Codes
class ErrorCodes {
  ErrorCodes._();

  static const String validationError = 'VALIDATION_ERROR';
  static const String unauthorized = 'UNAUTHORIZED';
  static const String invalidCredentials = 'INVALID_CREDENTIALS';
  static const String emailExists = 'EMAIL_EXISTS';
  static const String rateLimitExceeded = 'RATE_LIMIT_EXCEEDED';
  static const String jwtError = 'JWT_ERROR';
  static const String jwtExpired = 'JWT_EXPIRED';
  static const String networkError = 'NETWORK_ERROR';
  static const String serverError = 'INTERNAL_ERROR';
}
