import 'package:intl/intl.dart';

/// Time-based and Hindu greetings for dashboard.
class GreetingUtils {
  GreetingUtils._();

  /// Returns time-based greeting: Good Morning / Good Afternoon / Good Evening.
  static String timeBasedGreeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Good Morning';
    if (hour < 17) return 'Good Afternoon';
    return 'Good Evening';
  }

  /// Short time-based greeting for compact UI.
  static String timeBasedGreetingShort() {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Morning';
    if (hour < 17) return 'Afternoon';
    return 'Evening';
  }

  /// Hindu greetings / slogans. Rotate or pick by time/context.
  static const List<String> hinduGreetings = [
    'जय श्री राम', // Jai Shree Ram
    'जय श्री कृष्ण', // Jai Shree Krishna
    'हर हर महादेव', // Har Har Mahadev
    'ॐ नमः शिवाय', // Om Namah Shivaya
    'मंत्र has solutions for every life problem',
  ];

  /// Primary slogan for hero section.
  static const String mainSlogan =
      'Mantra has solutions for every life problem';

  /// Default Hindu greeting (Devanagari).
  static const String jaiShreeRam = 'जय श्री राम';

  /// Footer text.
  static const String craftedInBharat = 'Crafted with ❤️ in Bharat';

  /// Formatted time for display (e.g. "3:30 PM").
  static String get formattedTime => DateFormat.jm().format(DateTime.now());

  /// Day name (e.g. "Monday").
  static String get dayName => DateFormat.EEEE().format(DateTime.now());
}
