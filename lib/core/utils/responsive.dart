import 'package:flutter/material.dart';

/// Responsive Utility Class
/// Provides adaptive sizing without initialization
/// Uses MediaQuery directly in each method
class Responsive {
  Responsive._();

  /// Get screen width from context
  static double _screenWidth(BuildContext context) {
    return MediaQuery.of(context).size.width;
  }

  /// Get screen height from context
  static double _screenHeight(BuildContext context) {
    return MediaQuery.of(context).size.height;
  }

  /// Get responsive width
  static double width(BuildContext context, double percent) {
    return _screenWidth(context) * (percent / 100);
  }

  /// Get responsive height
  static double height(BuildContext context, double percent) {
    return _screenHeight(context) * (percent / 100);
  }

  /// Get responsive font size
  static double fontSize(BuildContext context, double size) {
    final width = _screenWidth(context);
    if (width < 360) {
      return size * 0.9; // Small phones
    } else if (width < 600) {
      return size; // Normal phones
    } else if (width < 900) {
      return size * 1.1; // Tablets
    } else {
      return size * 1.2; // Large tablets/desktop
    }
  }

  /// Get responsive padding
  static EdgeInsets padding(
    BuildContext context, {
    double? all,
    double? horizontal,
    double? vertical,
    double? top,
    double? bottom,
    double? left,
    double? right,
  }) {
    if (all != null) {
      final size = _getResponsiveSize(context, all);
      return EdgeInsets.all(size);
    }
    return EdgeInsets.only(
      top: _getResponsiveSize(context, top ?? vertical ?? 0),
      bottom: _getResponsiveSize(context, bottom ?? vertical ?? 0),
      left: _getResponsiveSize(context, left ?? horizontal ?? 0),
      right: _getResponsiveSize(context, right ?? horizontal ?? 0),
    );
  }

  /// Get responsive margin
  static EdgeInsets margin(
    BuildContext context, {
    double? all,
    double? horizontal,
    double? vertical,
    double? top,
    double? bottom,
    double? left,
    double? right,
  }) {
    return padding(
      context,
      all: all,
      horizontal: horizontal,
      vertical: vertical,
      top: top,
      bottom: bottom,
      left: left,
      right: right,
    );
  }

  /// Get responsive size based on screen width
  static double _getResponsiveSize(BuildContext context, double size) {
    final width = _screenWidth(context);
    if (width < 360) {
      return size * 0.85; // Small phones
    } else if (width < 600) {
      return size; // Normal phones
    } else if (width < 900) {
      return size * 1.15; // Tablets
    } else {
      return size * 1.3; // Large tablets/desktop
    }
  }

  /// Check if device is phone
  static bool isPhone(BuildContext context) => _screenWidth(context) < 600;

  /// Check if device is tablet
  static bool isTablet(BuildContext context) {
    final width = _screenWidth(context);
    return width >= 600 && width < 900;
  }

  /// Check if device is desktop
  static bool isDesktop(BuildContext context) => _screenWidth(context) >= 900;

  /// Check if device is small phone
  static bool isSmallPhone(BuildContext context) => _screenWidth(context) < 360;

  /// Get responsive icon size
  static double iconSize(BuildContext context, double size) {
    return _getResponsiveSize(context, size);
  }

  /// Get responsive border radius
  static double radius(BuildContext context, double radius) {
    return _getResponsiveSize(context, radius);
  }

  /// Get responsive spacing
  static SizedBox spacing(
    BuildContext context, {
    double? width,
    double? height,
  }) {
    return SizedBox(
      width: width != null ? _getResponsiveSize(context, width) : null,
      height: height != null ? _getResponsiveSize(context, height) : null,
    );
  }
}
