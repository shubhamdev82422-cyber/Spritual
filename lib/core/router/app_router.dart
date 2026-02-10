import 'package:flutter/material.dart';

import '../constants/route_constants.dart';
import '../../presentation/screens/auth/forgot_password/forgot_password_screen.dart';
import '../../presentation/screens/auth/login/login_screen.dart';
import '../../presentation/screens/auth/register/register_screen.dart';
import '../../presentation/screens/dashboard/dashboard_screen.dart';
import '../../presentation/screens/profile/profile_screen.dart';
import '../../presentation/screens/settings/language_selection_screen.dart';
import '../../presentation/screens/splash/splash_screen.dart';

/// App Router - Flutter Built-in Navigation
/// Uses Navigator 2.0 pattern with RouteInformationParser and RouterDelegate
class AppRouter {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    final args = settings.arguments;

    switch (settings.name) {
      // Splash
      case RouteConstants.splash:
        return _buildRoute(const SplashScreen(), settings);

      // Auth Routes
      case RouteConstants.login:
        return _buildRoute(const LoginScreen(), settings);
      case RouteConstants.register:
        return _buildRoute(const RegisterScreen(), settings);
      case RouteConstants.forgotPassword:
        return _buildRoute(
          const ForgotPasswordScreen(),
          settings,
        );

      // Main Routes - Dashboard with bottom nav (Home, Explore, Mantras, Settings)
      case RouteConstants.home:
        return _buildRoute(const DashboardScreen(), settings);

      // Profile
      case RouteConstants.profile:
        return _buildRoute(const ProfileScreen(), settings);

      // Settings
      case RouteConstants.languageSelection:
        return _buildRoute(const LanguageSelectionScreen(), settings);

      // Default Route
      default:
        return _buildRoute(
          Scaffold(
            body: Center(
              child: Text('Route ${settings.name} not found'),
            ),
          ),
          settings,
        );
    }
  }

  /// Build a route with fade transition
  static PageRouteBuilder<dynamic> _buildRoute(
    Widget page,
    RouteSettings settings,
  ) {
    return PageRouteBuilder(
      settings: settings,
      pageBuilder: (context, animation, secondaryAnimation) => page,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        // Fade transition
        return FadeTransition(
          opacity: animation,
          child: child,
        );
      },
      transitionDuration: const Duration(milliseconds: 300),
    );
  }

  /// Build a route with slide transition
  static PageRouteBuilder<dynamic> buildSlideRoute(
    Widget page,
    RouteSettings settings, {
    Offset beginOffset = const Offset(1.0, 0.0),
  }) {
    return PageRouteBuilder(
      settings: settings,
      pageBuilder: (context, animation, secondaryAnimation) => page,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        // Slide transition
        return SlideTransition(
          position: Tween<Offset>(
            begin: beginOffset,
            end: Offset.zero,
          ).animate(
            CurvedAnimation(
              parent: animation,
              curve: Curves.easeInOut,
            ),
          ),
          child: child,
        );
      },
      transitionDuration: const Duration(milliseconds: 300),
    );
  }

  /// Build a route with scale transition
  static PageRouteBuilder<dynamic> buildScaleRoute(
    Widget page,
    RouteSettings settings,
  ) {
    return PageRouteBuilder(
      settings: settings,
      pageBuilder: (context, animation, secondaryAnimation) => page,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        // Scale transition
        return ScaleTransition(
          scale: Tween<double>(
            begin: 0.0,
            end: 1.0,
          ).animate(
            CurvedAnimation(
              parent: animation,
              curve: Curves.easeInOut,
            ),
          ),
          child: child,
        );
      },
      transitionDuration: const Duration(milliseconds: 300),
    );
  }
}

/// Navigation Helper Extension
extension NavigationExtension on BuildContext {
  /// Navigate to a route
  Future<T?> navigateTo<T>(String routeName, {Object? arguments}) {
    return Navigator.pushNamed<T>(
      this,
      routeName,
      arguments: arguments,
    );
  }

  /// Navigate and replace current route
  Future<T?> navigateReplacement<T>(String routeName, {Object? arguments}) {
    return Navigator.pushReplacementNamed(
      this,
      routeName,
      arguments: arguments,
    );
  }

  /// Navigate and remove all previous routes
  Future<T?> navigateAndRemoveUntil<T>(
    String routeName, {
    Object? arguments,
  }) {
    return Navigator.pushNamedAndRemoveUntil<T>(
      this,
      routeName,
      (route) => false,
      arguments: arguments,
    );
  }

  /// Go back
  void goBack<T>([T? result]) {
    Navigator.pop(this, result);
  }

  /// Check if can go back
  bool canGoBack() {
    return Navigator.canPop(this);
  }
}
