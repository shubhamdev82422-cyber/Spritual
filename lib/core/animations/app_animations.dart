import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

/// App Animations Helper
class AppAnimations {
  AppAnimations._();

  /// Fade in animation
  static Widget fadeIn({
    required Widget child,
    Duration duration = const Duration(milliseconds: 500),
    Duration delay = Duration.zero,
  }) {
    return child
        .animate()
        .fadeIn(duration: duration, delay: delay)
        .slideY(begin: 0.1, end: 0, duration: duration, delay: delay);
  }

  /// Slide in from bottom
  static Widget slideInFromBottom({
    required Widget child,
    Duration duration = const Duration(milliseconds: 500),
    Duration delay = Duration.zero,
  }) {
    return child
        .animate()
        .slideY(begin: 1.0, end: 0, duration: duration, delay: delay)
        .fadeIn(duration: duration, delay: delay);
  }

  /// Slide in from top
  static Widget slideInFromTop({
    required Widget child,
    Duration duration = const Duration(milliseconds: 500),
    Duration delay = Duration.zero,
  }) {
    return child
        .animate()
        .slideY(begin: -1.0, end: 0, duration: duration, delay: delay)
        .fadeIn(duration: duration, delay: delay);
  }

  /// Scale in animation
  static Widget scaleIn({
    required Widget child,
    Duration duration = const Duration(milliseconds: 500),
    Duration delay = Duration.zero,
  }) {
    return child
        .animate()
        .scale(begin: const Offset(0.8, 0.8), end: const Offset(1.0, 1.0),
            duration: duration, delay: delay)
        .fadeIn(duration: duration, delay: delay);
  }

  /// Shimmer effect
  static Widget shimmer({
    required Widget child,
    Color baseColor = Colors.grey,
    Color highlightColor = Colors.white,
  }) {
    return child.animate(onPlay: (controller) => controller.repeat()).shimmer(
          duration: const Duration(milliseconds: 1500),
          color: highlightColor,
          angle: 0.5,
        );
  }

  /// Pulse animation
  static Widget pulse({
    required Widget child,
    Duration duration = const Duration(milliseconds: 1000),
  }) {
    return child
        .animate(onPlay: (controller) => controller.repeat())
        .scale(
          begin: const Offset(1.0, 1.0),
          end: const Offset(1.1, 1.1),
          duration: duration,
          curve: Curves.easeInOut,
        );
  }

  /// Bounce animation
  static Widget bounce({
    required Widget child,
    Duration duration = const Duration(milliseconds: 500),
  }) {
    return child.animate().scale(
          begin: const Offset(0.0, 0.0),
          end: const Offset(1.0, 1.0),
          duration: duration,
          curve: Curves.elasticOut,
        );
  }

  /// Staggered list animation
  static List<Widget> staggeredList({
    required List<Widget> children,
    Duration duration = const Duration(milliseconds: 300),
    Duration delayBetween = const Duration(milliseconds: 100),
  }) {
    return children.asMap().entries.map((entry) {
      final index = entry.key;
      final child = entry.value;
      return child.animate().fadeIn(
            duration: duration,
            delay: delayBetween * index,
          ).slideY(
            begin: 0.2,
            end: 0,
            duration: duration,
            delay: delayBetween * index,
          );
    }).toList();
  }
}

/// Animation Constants
class AnimationDurations {
  AnimationDurations._();

  static const Duration fast = Duration(milliseconds: 200);
  static const Duration normal = Duration(milliseconds: 300);
  static const Duration slow = Duration(milliseconds: 500);
  static const Duration verySlow = Duration(milliseconds: 800);
}

class AnimationCurves {
  AnimationCurves._();

  static const Curve easeInOut = Curves.easeInOut;
  static const Curve easeOut = Curves.easeOut;
  static const Curve easeIn = Curves.easeIn;
  static const Curve elastic = Curves.elasticOut;
  static const Curve bounce = Curves.bounceOut;
}
