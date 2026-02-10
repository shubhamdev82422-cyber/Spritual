import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

/// App Text Styles - Material 3 Typography with Spiritual Fonts
class AppTextStyles {
  AppTextStyles._();

  // ==================== Static Styles for Theme ====================
  // These are used in ThemeData where context is not available

  static TextStyle get _baseDisplayStyle => GoogleFonts.playfairDisplay(
    color: AppColors.textPrimary,
  );

  static TextStyle get _baseBodyStyle => GoogleFonts.poppins(
    color: AppColors.textPrimary,
  );

  // Display Styles - Static (for theme)
  static TextStyle get displayLarge => _baseDisplayStyle.copyWith(
    fontSize: 57,
    fontWeight: FontWeight.w400,
    letterSpacing: -0.25,
    height: 1.12,
  );

  static TextStyle get displayMedium => _baseDisplayStyle.copyWith(
    fontSize: 45,
    fontWeight: FontWeight.w400,
    letterSpacing: 0,
    height: 1.16,
  );

  static TextStyle get displaySmall => _baseDisplayStyle.copyWith(
    fontSize: 36,
    fontWeight: FontWeight.w400,
    letterSpacing: 0,
    height: 1.22,
  );

  // Headline Styles - Static (for theme)
  static TextStyle get headlineLarge => _baseDisplayStyle.copyWith(
    fontSize: 32,
    fontWeight: FontWeight.w600,
    letterSpacing: 0,
    height: 1.25,
  );

  static TextStyle get headlineMedium => _baseDisplayStyle.copyWith(
    fontSize: 28,
    fontWeight: FontWeight.w600,
    letterSpacing: 0,
    height: 1.29,
  );

  static TextStyle get headlineSmall => _baseDisplayStyle.copyWith(
    fontSize: 24,
    fontWeight: FontWeight.w600,
    letterSpacing: 0,
    height: 1.33,
  );

  // Title Styles - Static (for theme)
  static TextStyle get titleLarge => _baseBodyStyle.copyWith(
    fontSize: 22,
    fontWeight: FontWeight.w600,
    letterSpacing: 0,
    height: 1.27,
  );

  static TextStyle get titleMedium => _baseBodyStyle.copyWith(
    fontSize: 16,
    fontWeight: FontWeight.w500,
    letterSpacing: 0.15,
    height: 1.5,
  );

  static TextStyle get titleSmall => _baseBodyStyle.copyWith(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    letterSpacing: 0.1,
    height: 1.43,
  );

  // Body Styles - Static (for theme)
  static TextStyle get bodyLarge => _baseBodyStyle.copyWith(
    fontSize: 16,
    fontWeight: FontWeight.w400,
    letterSpacing: 0.5,
    height: 1.5,
  );

  static TextStyle get bodyMedium => _baseBodyStyle.copyWith(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    letterSpacing: 0.25,
    height: 1.43,
  );

  static TextStyle get bodySmall => _baseBodyStyle.copyWith(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    letterSpacing: 0.4,
    color: AppColors.textSecondary,
    height: 1.33,
  );

  // Label Styles - Static (for theme)
  static TextStyle get labelLarge => _baseBodyStyle.copyWith(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    letterSpacing: 0.1,
    height: 1.43,
  );

  static TextStyle get labelMedium => _baseBodyStyle.copyWith(
    fontSize: 12,
    fontWeight: FontWeight.w500,
    letterSpacing: 0.5,
    height: 1.33,
  );

  static TextStyle get labelSmall => _baseBodyStyle.copyWith(
    fontSize: 11,
    fontWeight: FontWeight.w500,
    letterSpacing: 0.5,
    color: AppColors.textSecondary,
    height: 1.45,
  );

  // Custom Styles - Static (for theme)
  static TextStyle get buttonText => _baseBodyStyle.copyWith(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.5,
    color: AppColors.textOnPrimary,
    height: 1.5,
  );

  // ==================== Responsive Styles for Widgets ====================
  // These are used in widgets where context is available

  // Display Styles - Responsive
  static TextStyle displayLargeR(BuildContext context) => GoogleFonts.playfairDisplay(
    fontSize: _getResponsiveSize(context, 57),
    fontWeight: FontWeight.w400,
    letterSpacing: -0.25,
    color: AppColors.textPrimary,
    height: 1.12,
  );

  static TextStyle displayMediumR(BuildContext context) => GoogleFonts.playfairDisplay(
    fontSize: _getResponsiveSize(context, 45),
    fontWeight: FontWeight.w400,
    letterSpacing: 0,
    color: AppColors.textPrimary,
    height: 1.16,
  );

  static TextStyle displaySmallR(BuildContext context) => GoogleFonts.playfairDisplay(
    fontSize: _getResponsiveSize(context, 36),
    fontWeight: FontWeight.w400,
    letterSpacing: 0,
    color: AppColors.textPrimary,
    height: 1.22,
  );

  // Headline Styles - Responsive
  static TextStyle headlineLargeR(BuildContext context) => GoogleFonts.playfairDisplay(
    fontSize: _getResponsiveSize(context, 32),
    fontWeight: FontWeight.w600,
    letterSpacing: 0,
    color: AppColors.textPrimary,
    height: 1.25,
  );

  static TextStyle headlineMediumR(BuildContext context) => GoogleFonts.playfairDisplay(
    fontSize: _getResponsiveSize(context, 28),
    fontWeight: FontWeight.w600,
    letterSpacing: 0,
    color: AppColors.textPrimary,
    height: 1.29,
  );

  static TextStyle headlineSmallR(BuildContext context) => GoogleFonts.playfairDisplay(
    fontSize: _getResponsiveSize(context, 24),
    fontWeight: FontWeight.w600,
    letterSpacing: 0,
    color: AppColors.textPrimary,
    height: 1.33,
  );

  // Title Styles - Responsive
  static TextStyle titleLargeR(BuildContext context) => GoogleFonts.poppins(
    fontSize: _getResponsiveSize(context, 22),
    fontWeight: FontWeight.w600,
    letterSpacing: 0,
    color: AppColors.textPrimary,
    height: 1.27,
  );

  static TextStyle titleMediumR(BuildContext context) => GoogleFonts.poppins(
    fontSize: _getResponsiveSize(context, 16),
    fontWeight: FontWeight.w500,
    letterSpacing: 0.15,
    color: AppColors.textPrimary,
    height: 1.5,
  );

  static TextStyle titleSmallR(BuildContext context) => GoogleFonts.poppins(
    fontSize: _getResponsiveSize(context, 14),
    fontWeight: FontWeight.w500,
    letterSpacing: 0.1,
    color: AppColors.textPrimary,
    height: 1.43,
  );

  // Body Styles - Responsive
  static TextStyle bodyLargeR(BuildContext context) => GoogleFonts.poppins(
    fontSize: _getResponsiveSize(context, 16),
    fontWeight: FontWeight.w400,
    letterSpacing: 0.5,
    color: AppColors.textPrimary,
    height: 1.5,
  );

  static TextStyle bodyMediumR(BuildContext context) => GoogleFonts.poppins(
    fontSize: _getResponsiveSize(context, 14),
    fontWeight: FontWeight.w400,
    letterSpacing: 0.25,
    color: AppColors.textPrimary,
    height: 1.43,
  );

  static TextStyle bodySmallR(BuildContext context) => GoogleFonts.poppins(
    fontSize: _getResponsiveSize(context, 12),
    fontWeight: FontWeight.w400,
    letterSpacing: 0.4,
    color: AppColors.textSecondary,
    height: 1.33,
  );

  // Label Styles - Responsive
  static TextStyle labelLargeR(BuildContext context) => GoogleFonts.poppins(
    fontSize: _getResponsiveSize(context, 14),
    fontWeight: FontWeight.w500,
    letterSpacing: 0.1,
    color: AppColors.textPrimary,
    height: 1.43,
  );

  static TextStyle labelMediumR(BuildContext context) => GoogleFonts.poppins(
    fontSize: _getResponsiveSize(context, 12),
    fontWeight: FontWeight.w500,
    letterSpacing: 0.5,
    color: AppColors.textPrimary,
    height: 1.33,
  );

  static TextStyle labelSmallR(BuildContext context) => GoogleFonts.poppins(
    fontSize: _getResponsiveSize(context, 11),
    fontWeight: FontWeight.w500,
    letterSpacing: 0.5,
    color: AppColors.textSecondary,
    height: 1.45,
  );

  // Custom Styles - Responsive
  static TextStyle mantraTextR(BuildContext context) => GoogleFonts.playfairDisplay(
    fontSize: _getResponsiveSize(context, 24),
    fontWeight: FontWeight.w500,
    letterSpacing: 0.5,
    color: AppColors.textPrimary,
    height: 1.5,
  );

  static TextStyle sanskritTextR(BuildContext context) => GoogleFonts.notoSansDevanagari(
    fontSize: _getResponsiveSize(context, 28),
    fontWeight: FontWeight.w400,
    letterSpacing: 1.0,
    color: AppColors.primary,
    height: 1.4,
  );

  static TextStyle buttonTextR(BuildContext context) => GoogleFonts.poppins(
    fontSize: _getResponsiveSize(context, 16),
    fontWeight: FontWeight.w600,
    letterSpacing: 0.5,
    color: AppColors.textOnPrimary,
    height: 1.5,
  );

  static TextStyle captionR(BuildContext context) => GoogleFonts.poppins(
    fontSize: _getResponsiveSize(context, 12),
    fontWeight: FontWeight.w400,
    letterSpacing: 0.4,
    color: AppColors.textSecondary,
    height: 1.33,
  );

  static TextStyle overlineR(BuildContext context) => GoogleFonts.poppins(
    fontSize: _getResponsiveSize(context, 10),
    fontWeight: FontWeight.w500,
    letterSpacing: 1.5,
    color: AppColors.textSecondary,
    height: 1.6,
  );

  // Helper method for responsive font sizing
  static double _getResponsiveSize(BuildContext context, double size) {
    final width = MediaQuery.of(context).size.width;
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

  // ==================== Legacy Support ====================
  // Keep old method names for backward compatibility
  // These delegate to responsive versions

  // static TextStyle displayLarge(BuildContext context) => displayLargeR(context);
  // static TextStyle displayMedium(BuildContext context) => displayMediumR(context);
  // static TextStyle displaySmall(BuildContext context) => displaySmallR(context);
  // static TextStyle headlineLarge(BuildContext context) => headlineLargeR(context);
  // static TextStyle headlineMedium(BuildContext context) => headlineMediumR(context);
  // static TextStyle headlineSmall(BuildContext context) => headlineSmallR(context);
  // static TextStyle titleLarge(BuildContext context) => titleLargeR(context);
  // static TextStyle titleMedium(BuildContext context) => titleMediumR(context);
  // static TextStyle titleSmall(BuildContext context) => titleSmallR(context);
  // static TextStyle bodyLarge(BuildContext context) => bodyLargeR(context);
  // static TextStyle bodyMedium(BuildContext context) => bodyMediumR(context);
  // static TextStyle bodySmall(BuildContext context) => bodySmallR(context);
  // static TextStyle labelLarge(BuildContext context) => labelLargeR(context);
  // static TextStyle labelMedium(BuildContext context) => labelMediumR(context);
  // static TextStyle labelSmall(BuildContext context) => labelSmallR(context);
  static TextStyle mantraText(BuildContext context) => mantraTextR(context);
  static TextStyle sanskritText(BuildContext context) => sanskritTextR(context);
  // static TextStyle buttonText(BuildContext context) => buttonTextR(context);
  static TextStyle caption(BuildContext context) => captionR(context);
  static TextStyle overline(BuildContext context) => overlineR(context);
}
