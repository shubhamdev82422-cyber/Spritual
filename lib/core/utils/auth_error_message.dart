import '../errors/api_error.dart';

/// Maps API error codes to user-facing messages (auth flows).
class AuthErrorMessage {
  AuthErrorMessage._();

  static String fromCode(String? code, String defaultMessage) {
    if (code == null) return defaultMessage;
    switch (code) {
      case ErrorCodes.emailExists:
        return 'Email already exists. Please use a different email.';
      case ErrorCodes.invalidCredentials:
        return 'Invalid email or password. Please try again.';
      case ErrorCodes.validationError:
        return 'Please check your input and try again.';
      case ErrorCodes.networkError:
        return 'Network error. Please check your internet connection.';
      case ErrorCodes.rateLimitExceeded:
        return 'Too many attempts. Please try again later.';
      case ErrorCodes.unauthorized:
      case ErrorCodes.jwtExpired:
      case ErrorCodes.jwtError:
        return 'Session expired. Please sign in again.';
      default:
        return defaultMessage;
    }
  }
}
