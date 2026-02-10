import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../constants/api_constants.dart';
import '../errors/api_error.dart';
import '../logger/network_log_interceptor.dart';
import '../../data/models/api_response.dart';
import '../../data/models/auth_models.dart';
import '../../data/models/media_models.dart';

/// API Service with Interceptors
class ApiService {
  late final Dio _dio;
  final FlutterSecureStorage _storage = const FlutterSecureStorage();

  ApiService() {
    _dio = Dio(
      BaseOptions(
        baseUrl: ApiConstants.baseUrl,
        connectTimeout: ApiConstants.connectTimeout,
        receiveTimeout: ApiConstants.receiveTimeout,
        sendTimeout: ApiConstants.sendTimeout,
        headers: {
          'Content-Type': ApiConstants.contentType,
          'Accept': ApiConstants.contentType,
        },
      ),
    );

    _setupInterceptors();
  }

  void _setupInterceptors() {
    // Request Interceptor - Add token
    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          // Add access token if available
          final token = await _storage.read(key: 'accessToken');
          if (token != null) {
            options.headers[ApiConstants.authorization] =
                '${ApiConstants.bearer} $token';
          }
          handler.next(options);
        },
        onError: (error, handler) async {
          // Handle 401 - Token expired
          if (error.response?.statusCode == 401) {
            final refreshed = await _refreshAccessToken();
            if (refreshed) {
              // Retry the original request
              final opts = error.requestOptions;
              final token = await _storage.read(key: 'accessToken');
              opts.headers[ApiConstants.authorization] =
                  '${ApiConstants.bearer} $token';
              try {
                final response = await _dio.request(
                  opts.path,
                  options: Options(
                    method: opts.method,
                    headers: opts.headers,
                  ),
                  data: opts.data,
                  queryParameters: opts.queryParameters,
                );
                return handler.resolve(response);
              } catch (e) {
                // Refresh failed, logout user
                await _logout();
                return handler.next(error);
              }
            } else {
              // Refresh failed, logout user
              await _logout();
            }
          }
          handler.next(error);
        },
      ),
    );

    // Network logging via common logger (request/response/error, sanitized)
    _dio.interceptors.add(
      NetworkLogInterceptor(
        logRequest: true,
        logResponse: true,
        logError: true,
      ),
    );
  }

  /// Refresh access token
  Future<bool> _refreshAccessToken() async {
    try {
      final refreshToken = await _storage.read(key: 'refreshToken');
      if (refreshToken == null) return false;

      final response = await _dio.post(
        ApiConstants.refreshToken,
        data: {'refreshToken': refreshToken},
      );

      if (response.statusCode == 200) {
        final data = response.data['data'];
        await _storage.write(
          key: 'accessToken',
          value: data['accessToken'],
        );
        return true;
      }
      return false;
    } catch (e) {
      return false;
    }
  }

  /// Logout - Clear tokens
  Future<void> _logout() async {
    await _storage.delete(key: 'accessToken');
    await _storage.delete(key: 'refreshToken');
  }

  /// Handle API Response
  ApiResponse<T> _handleResponse<T>(
    Response response,
    T Function(dynamic)? fromJson,
  ) {
    if (response.statusCode! >= 200 && response.statusCode! < 300) {
      return ApiResponse.fromJson(response.data, fromJson);
    } else {
      throw ApiError.fromJson(response.data);
    }
  }

  /// Handle API Error
  ApiError _handleError(dynamic error) {
    if (error is DioException) {
      if (error.response != null) {
        return ApiError.fromJson(error.response!.data);
      } else if (error.type == DioExceptionType.connectionTimeout ||
          error.type == DioExceptionType.receiveTimeout ||
          error.type == DioExceptionType.sendTimeout) {
        return ApiError(
          message: 'Connection timeout. Please check your internet connection.',
          code: ErrorCodes.networkError,
        );
      } else if (error.type == DioExceptionType.connectionError) {
        return ApiError(
          message: 'No internet connection. Please check your network.',
          code: ErrorCodes.networkError,
        );
      }
    }
    return ApiError.fromDioError(error);
  }

  // ==================== Auth Endpoints ====================

  /// Register User
  Future<ApiResponse<AuthResponse>> register(RegisterRequest request) async {
    try {
      final response = await _dio.post(
        ApiConstants.register,
        data: request.toJson(),
      );
      return _handleResponse<AuthResponse>(
        response,
        (json) => AuthResponse.fromJson(json),
      );
    } catch (e) {
      throw _handleError(e);
    }
  }

  /// Login User
  Future<ApiResponse<AuthResponse>> login(LoginRequest request) async {
    try {
      final response = await _dio.post(
        ApiConstants.login,
        data: request.toJson(),
      );
      return _handleResponse<AuthResponse>(
        response,
        (json) => AuthResponse.fromJson(json),
      );
    } catch (e) {
      throw _handleError(e);
    }
  }

  /// Logout User
  Future<ApiResponse<void>> logout() async {
    try {
      final response = await _dio.post(ApiConstants.logout);
      await _logout();
      return _handleResponse<void>(response, null);
    } catch (e) {
      await _logout(); // Clear tokens even if API call fails
      throw _handleError(e);
    }
  }

  /// Get Current User (profile)
  Future<ApiResponse<UserModel>> getCurrentUser() async {
    try {
      final response = await _dio.get(ApiConstants.currentUser);
      return _handleResponse<UserModel>(
        response,
        (json) => UserModel.fromJson(json),
      );
    } catch (e) {
      throw _handleError(e);
    }
  }

  /// Update Profile (PATCH /auth/me)
  Future<ApiResponse<UserModel>> updateProfile(
      UpdateProfileRequest request) async {
    try {
      final response = await _dio.patch(
        ApiConstants.updateProfile,
        data: request.toJson(),
      );
      return _handleResponse<UserModel>(
        response,
        (json) => UserModel.fromJson(json),
      );
    } catch (e) {
      throw _handleError(e);
    }
  }

  /// Forgot Password
  Future<ApiResponse<void>> forgotPassword(String email) async {
    try {
      final response = await _dio.post(
        ApiConstants.forgotPassword,
        data: {'email': email},
      );
      return _handleResponse<void>(response, null);
    } catch (e) {
      throw _handleError(e);
    }
  }

  /// Reset Password
  Future<ApiResponse<void>> resetPassword({
    required String token,
    required String password,
  }) async {
    try {
      final response = await _dio.post(
        ApiConstants.resetPassword,
        data: {
          'token': token,
          'password': password,
        },
      );
      return _handleResponse<void>(response, null);
    } catch (e) {
      throw _handleError(e);
    }
  }

  // ==================== Media Endpoints ====================

  /// Upload image (multipart). Optional [folder] e.g. 'profile', 'media'.
  Future<ApiResponse<MediaUploadResult>> uploadImage(
    File file, {
    String folder = 'media',
  }) async {
    try {
      final formData = FormData.fromMap({
        'file': await MultipartFile.fromFile(
          file.path,
          filename: file.path.split(Platform.pathSeparator).last,
        ),
      });
      final response = await _dio.post(
        ApiConstants.mediaUpload,
        data: formData,
        queryParameters: {'folder': folder},
        options: Options(
          sendTimeout: const Duration(seconds: 60),
          receiveTimeout: const Duration(seconds: 30),
          contentType: 'multipart/form-data',
        ),
      );
      return _handleResponse<MediaUploadResult>(
        response,
        (json) => MediaUploadResult.fromJson(json as Map<String, dynamic>),
      );
    } catch (e) {
      throw _handleError(e);
    }
  }
}
