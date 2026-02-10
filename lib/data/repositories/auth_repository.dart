import '../../core/services/api_service.dart';
import '../../core/errors/api_error.dart';
import '../models/auth_models.dart';
import '../models/api_response.dart';

/// Auth Repository - Handles authentication operations
class AuthRepository {
  final ApiService _apiService;

  AuthRepository(this._apiService);

  /// Register a new user
  Future<AuthResponse> register(RegisterRequest request) async {
    try {
      final response = await _apiService.register(request);
      if (response.isSuccess && response.data != null) {
        return response.data!;
      }
      throw ApiError(
        message: response.message,
        code: response.error?.code,
      );
    } catch (e) {
      if (e is ApiError) rethrow;
      throw ApiError.fromDioError(e);
    }
  }

  /// Login user
  Future<AuthResponse> login(LoginRequest request) async {
    try {
      final response = await _apiService.login(request);
      if (response.isSuccess && response.data != null) {
        return response.data!;
      }
      throw ApiError(
        message: response.message,
        code: response.error?.code,
      );
    } catch (e) {
      if (e is ApiError) rethrow;
      throw ApiError.fromDioError(e);
    }
  }

  /// Logout user
  Future<void> logout() async {
    try {
      await _apiService.logout();
    } catch (e) {
      // Even if API call fails, logout locally
      throw ApiError.fromDioError(e);
    }
  }

  /// Get current user (profile)
  Future<UserModel> getCurrentUser() async {
    try {
      final response = await _apiService.getCurrentUser();
      if (response.isSuccess && response.data != null) {
        return response.data!;
      }
      throw ApiError(
        message: response.message,
        code: response.error?.code,
      );
    } catch (e) {
      if (e is ApiError) rethrow;
      throw ApiError.fromDioError(e);
    }
  }

  /// Update profile
  Future<UserModel> updateProfile(UpdateProfileRequest request) async {
    try {
      final response = await _apiService.updateProfile(request);
      if (response.isSuccess && response.data != null) {
        return response.data!;
      }
      throw ApiError(
        message: response.message,
        code: response.error?.code,
      );
    } catch (e) {
      if (e is ApiError) rethrow;
      throw ApiError.fromDioError(e);
    }
  }

  /// Forgot password
  Future<void> forgotPassword(String email) async {
    try {
      final response = await _apiService.forgotPassword(email);
      if (!response.isSuccess) {
        throw ApiError(
          message: response.message,
          code: response.error?.code,
        );
      }
    } catch (e) {
      if (e is ApiError) rethrow;
      throw ApiError.fromDioError(e);
    }
  }

  /// Reset password
  Future<void> resetPassword({
    required String token,
    required String password,
  }) async {
    try {
      final response = await _apiService.resetPassword(
        token: token,
        password: password,
      );
      if (!response.isSuccess) {
        throw ApiError(
          message: response.message,
          code: response.error?.code,
        );
      }
    } catch (e) {
      if (e is ApiError) rethrow;
      throw ApiError.fromDioError(e);
    }
  }
}
