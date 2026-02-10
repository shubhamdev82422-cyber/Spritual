import '../../core/errors/api_error.dart';

/// Standard API Response Model
class ApiResponse<T> {
  final bool success;
  final String message;
  final T? data;
  final ApiError? error;
  final Map<String, dynamic>? meta;

  ApiResponse({
    required this.success,
    required this.message,
    this.data,
    this.error,
    this.meta,
  });

  factory ApiResponse.fromJson(
    Map<String, dynamic> json,
    T Function(dynamic)? fromJsonT,
  ) {
    return ApiResponse<T>(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      data: json['data'] != null && fromJsonT != null
          ? fromJsonT(json['data'])
          : json['data'] as T?,
      error: json['error'] != null
          ? ApiError.fromJson({'error': json['error'], 'message': json['message']})
          : null,
      meta: json['meta'] as Map<String, dynamic>?,
    );
  }

  bool get isSuccess => success && error == null;
  bool get isError => !success || error != null;
}
