import 'package:fleek/config/theme/app_colors.dart';
import 'package:flutter/material.dart';

/// Extension methods for working with the Material 3 design system
extension ThemeExtensions on BuildContext {
  /// Get the current color scheme
  ColorScheme get colorScheme => Theme.of(this).colorScheme;

  /// Get the current text theme
  TextTheme get textTheme => Theme.of(this).textTheme;

  /// Get the current theme brightness
  Brightness get brightness => Theme.of(this).brightness;

  /// Check if the current theme is dark
  bool get isDarkMode => brightness == Brightness.dark;

  /// Get surface color with elevation
  Color getSurfaceWithElevation(int elevation) {
    return AppColors.getSurfaceElevation(colorScheme.surface, elevation);
  }

  /// Get primary color with opacity
  Color getPrimaryWithOpacity(double opacity) {
    return colorScheme.primary.withValues(alpha: opacity);
  }

  /// Get surface variant color with opacity
  Color getSurfaceVariantWithOpacity(double opacity) {
    return colorScheme.surfaceContainerHighest.withValues(alpha: opacity);
  }

  /// Get outline color with opacity
  Color getOutlineWithOpacity(double opacity) {
    return colorScheme.outline.withValues(alpha: opacity);
  }

  /// Get the current background gradient
  LinearGradient get backgroundGradient => isDarkMode
      ? AppColors.darkBackgroundGradient
      : AppColors.lightBackgroundGradient;
}

/// Extension for Color to add Material 3 design system utilities
extension ColorExtensions on Color {
  /// Get a lighter version of this color
  Color get lighter => withValues(alpha: 0.8);

  /// Get a darker version of this color
  Color get darker => withValues(alpha: 0.6);

  /// Get a very light version of this color
  Color get veryLight => withValues(alpha: 0.2);

  /// Get a very dark version of this color
  Color get veryDark => withValues(alpha: 0.4);

  /// Blend this color with another color
  Color blend(Color other, double factor) {
    return Color.lerp(this, other, factor)!;
  }
}

/// Material 3 design system constants
class Material3Constants {
  Material3Constants._();

  // Elevation values
  static const double elevation0 = 0;
  static const double elevation1 = 1;
  static const double elevation2 = 3;
  static const double elevation3 = 6;
  static const double elevation4 = 8;
  static const double elevation5 = 12;

  // Border radius values
  static const double radiusSmall = 4;
  static const double radiusMedium = 8;
  static const double radiusLarge = 12;
  static const double radiusExtraLarge = 16;
  static const double radiusFull = 24;

  // Spacing values
  static const double spacing4 = 4;
  static const double spacing8 = 8;
  static const double spacing12 = 12;
  static const double spacing16 = 16;
  static const double spacing20 = 20;
  static const double spacing24 = 24;
  static const double spacing32 = 32;
  static const double spacing40 = 40;
  static const double spacing48 = 48;

  // Animation durations
  static const Duration durationShort = Duration(milliseconds: 200);
  static const Duration durationMedium = Duration(milliseconds: 300);
  static const Duration durationLong = Duration(milliseconds: 500);

  // Animation curves
  static const Curve curveEaseInOut = Curves.easeInOut;
  static const Curve curveFastOutSlowIn = Curves.fastOutSlowIn;
  static const Curve curveFastOutLinearIn = Curves.fastLinearToSlowEaseIn;
  static const Curve curveLinearOutSlowIn = Curves.linearToEaseOut;
}

/// Surface elevation helper class
class SurfaceElevation {
  SurfaceElevation._();

  /// Get surface color with elevation for light theme
  static Color light(int elevation) {
    return AppColors.getSurfaceElevation(
      AppColors.lightColorScheme.surface,
      elevation,
    );
  }

  /// Get surface color with elevation for dark theme
  static Color dark(int elevation) {
    return AppColors.getSurfaceElevation(
      AppColors.darkColorScheme.surface,
      elevation,
    );
  }

  /// Get surface color with elevation based on brightness
  static Color get(Brightness brightness, int elevation) {
    final baseSurface = brightness == Brightness.light
        ? AppColors.lightColorScheme.surface
        : AppColors.darkColorScheme.surface;
    return AppColors.getSurfaceElevation(baseSurface, elevation);
  }
}

/// Color scheme utilities
class ColorSchemeUtils {
  ColorSchemeUtils._();

  /// Get a color scheme with custom primary color
  static ColorScheme withPrimary(Color primary, {bool isDark = false}) {
    final baseScheme = isDark
        ? AppColors.darkColorScheme
        : AppColors.lightColorScheme;
    return baseScheme.copyWith(primary: primary);
  }

  /// Get a color scheme with custom surface color
  static ColorScheme withSurface(Color surface, {bool isDark = false}) {
    final baseScheme = isDark
        ? AppColors.darkColorScheme
        : AppColors.lightColorScheme;
    return baseScheme.copyWith(surface: surface);
  }

  /// Get a color scheme with custom background color
  static ColorScheme withBackground(Color background, {bool isDark = false}) {
    final baseScheme = isDark
        ? AppColors.darkColorScheme
        : AppColors.lightColorScheme;
    return baseScheme.copyWith(surface: background);
  }
}
