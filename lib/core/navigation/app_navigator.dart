import 'package:flutter/material.dart';

import '../constants/route_constants.dart';

/// Central navigation helper. Use route names from [RouteConstants].
/// Keeps navigation logic in one place.
class AppNavigator {
  AppNavigator._();

  /// Push [routeName] and optionally [arguments]. Returns result when popped.
  static Future<T?> push<T>(BuildContext context, String routeName,
      {Object? arguments}) {
    return Navigator.pushNamed<T>(context, routeName, arguments: arguments);
  }

  /// Replace current route with [routeName]. Use for login -> home, splash -> login.
  static Future<T?> pushReplacement<T>(BuildContext context, String routeName,
      {Object? arguments}) {
    return Navigator.pushReplacementNamed<T, T>(context, routeName,
        arguments: arguments);
  }

  /// Push [routeName] and remove all previous routes (e.g. after login).
  static Future<T?> pushAndRemoveUntil<T>(
      BuildContext context, String routeName,
      {Object? arguments}) {
    return Navigator.pushNamedAndRemoveUntil<T>(
      context,
      routeName,
      (route) => false,
      arguments: arguments,
    );
  }

  /// Pop current route with optional [result].
  static void pop<T>(BuildContext context, [T? result]) {
    if (Navigator.canPop(context)) {
      Navigator.pop(context, result);
    }
  }

  static bool canPop(BuildContext context) => Navigator.canPop(context);

  // ---------- Named shortcuts using RouteConstants ----------

  static Future<void> toHome(BuildContext context) =>
      pushReplacement(context, RouteConstants.home);

  static Future<void> toLogin(BuildContext context) =>
      pushReplacement(context, RouteConstants.login);

  static Future<void> toRegister(BuildContext context) =>
      push(context, RouteConstants.register);

  static Future<void> toForgotPassword(BuildContext context) =>
      push(context, RouteConstants.forgotPassword);

  static Future<void> toSplash(BuildContext context) =>
      pushAndRemoveUntil(context, RouteConstants.splash);

  static Future<void> toLanguageSelection(BuildContext context) =>
      push(context, RouteConstants.languageSelection);

  static Future<void> toProfile(BuildContext context) =>
      push(context, RouteConstants.profile);
}
