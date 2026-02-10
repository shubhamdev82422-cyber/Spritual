/// API Constants
class ApiConstants {
  ApiConstants._();

  // Base URL - Change based on environment
  // For emulator: http://10.0.2.2:3000
  // For physical device: http://YOUR_COMPUTER_IP:3000
  // static const String baseUrl = 'http://localhost:3000/api/v1';
  static const String baseUrl = 'http://10.0.2.2:3000/api/v1';

  // API Endpoints
  static const String auth = '/auth';
  static const String register = '$auth/register';
  static const String login = '$auth/login';
  static const String logout = '$auth/logout';
  static const String refreshToken = '$auth/refresh';
  static const String forgotPassword = '$auth/forgot-password';
  static const String resetPassword = '$auth/reset-password';
  static const String currentUser = '$auth/me';
  static const String updateProfile = '$auth/me';

  // Media
  static const String media = '/media';
  static const String mediaUpload = '$media/upload';

  // Timeouts
  static const Duration connectTimeout = Duration(seconds: 30);
  static const Duration receiveTimeout = Duration(seconds: 30);
  static const Duration sendTimeout = Duration(seconds: 30);

  // Headers
  static const String contentType = 'application/json';
  static const String authorization = 'Authorization';
  static const String bearer = 'Bearer';
}
