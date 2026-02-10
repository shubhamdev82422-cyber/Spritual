import 'package:flutter/material.dart';

/// App Colors - Saffron (Bhagwa) and White Theme
/// 
/// Primary: Bhagwa / Saffron (#FF9933)
/// Secondary: White (#FFFFFF)
/// Accent: Deep Brown / Gold (#8B4513)
class AppColors {
  AppColors._();

  // Primary Colors - Saffron/Bhagwa
  static const Color primary = Color(0xFFFF9933); // Saffron/Bhagwa
  static const Color primaryLight = Color(0xFFFFB366);
  static const Color primaryDark = Color(0xFFCC7700);
  
  // Secondary Colors - White
  static const Color secondary = Color(0xFFFFFFFF);
  static const Color secondaryLight = Color(0xFFFAFAFA);
  static const Color secondaryDark = Color(0xFFF5F5F5);
  
  // Accent Colors - Deep Brown / Gold
  static const Color accent = Color(0xFF8B4513); // Deep Brown
  static const Color accentLight = Color(0xFFB87333); // Gold
  static const Color accentDark = Color(0xFF654321);
  
  // Background Colors
  static const Color background = Color(0xFFFFFFFF);
  static const Color backgroundLight = Color(0xFFFAFAFA);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceVariant = Color(0xFFF5F5F5);
  
  // Text Colors
  static const Color textPrimary = Color(0xFF1A1A1A);
  static const Color textSecondary = Color(0xFF666666);
  static const Color textTertiary = Color(0xFF999999);
  static const Color textOnPrimary = Color(0xFFFFFFFF);
  static const Color textOnAccent = Color(0xFFFFFFFF);
  
  // Semantic Colors
  static const Color success = Color(0xFF4CAF50);
  static const Color error = Color(0xFFE53935);
  static const Color warning = Color(0xFFFF9800);
  static const Color info = Color(0xFF2196F3);
  
  // Border Colors
  static const Color border = Color(0xFFE0E0E0);
  static const Color borderLight = Color(0xFFF0F0F0);
  
  // Divider
  static const Color divider = Color(0xFFE0E0E0);
  
  // Shadow Colors
  static const Color shadow = Color(0x1A000000);
  static const Color shadowLight = Color(0x0D000000);
  
  // Overlay
  static const Color overlay = Color(0x80000000);
  static const Color overlayLight = Color(0x40000000);
  
  // Gradient Colors
  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFFFF9933),
      Color(0xFFFFB366),
    ],
  );
  
  static const LinearGradient accentGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFF8B4513),
      Color(0xFFB87333),
    ],
  );
  
  static const LinearGradient backgroundGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      Color(0xFFFFFFFF),
      Color(0xFFFFF8F0),
    ],
  );
}
