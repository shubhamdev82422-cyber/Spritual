import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

/// App-wide snackbar helper. Use this for all success, error, and info messages
/// instead of calling ScaffoldMessenger.showSnackBar directly.
class AppSnackBar {
  AppSnackBar._();

  static void show(
    BuildContext context, {
    required String message,
    bool isError = false,
    bool isSuccess = false,
    Duration duration = const Duration(seconds: 3),
    SnackBarAction? action,
  }) {
    if (!context.mounted) return;

    final backgroundColor = isError
        ? AppColors.error
        : isSuccess
            ? AppColors.primary
            : AppColors.surfaceVariant;

    final snackBar = SnackBar(
      content: Text(message),
      backgroundColor: backgroundColor,
      behavior: SnackBarBehavior.floating,
      duration: duration,
      action: action,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
    );

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(snackBar);
  }

  static void showError(BuildContext context, String message,
      {Duration? duration}) {
    show(
      context,
      message: message,
      isError: true,
      duration: duration ?? const Duration(seconds: 4),
    );
  }

  static void showSuccess(BuildContext context, String message,
      {Duration? duration}) {
    show(
      context,
      message: message,
      isSuccess: true,
      duration: duration ?? const Duration(seconds: 2),
    );
  }

  static void showInfo(BuildContext context, String message,
      {Duration? duration}) {
    show(
      context,
      message: message,
      duration: duration ?? const Duration(seconds: 3),
    );
  }
}
