import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // Tonal Palettes
  // Primary: Purple-blue palette
  static const Color primary0 = Color(0xFF000000);
  static const Color primary10 = Color(0xFF21005D);
  static const Color primary20 = Color(0xFF381E72);
  static const Color primary30 = Color(0xFF4F378B);
  static const Color primary40 = Color(0xFF6750A4);
  static const Color primary50 = Color(0xFF7F67BE);
  static const Color primary60 = Color(0xFF9A82DB);
  static const Color primary70 = Color(0xFFB69DF8);
  static const Color primary80 = Color(0xFFD0BCFF);
  static const Color primary90 = Color(0xFFEADDFF);
  static const Color primary95 = Color(0xFFF3EDFF);
  static const Color primary99 = Color(0xFFFEFBFF);
  static const Color primary100 = Color(0xFFFFFFFF);

  // Secondary: Purple palette
  static const Color secondary0 = Color(0xFF000000);
  static const Color secondary10 = Color(0xFF1D192B);
  static const Color secondary20 = Color(0xFF332D41);
  static const Color secondary30 = Color(0xFF4A4458);
  static const Color secondary40 = Color(0xFF625B71);
  static const Color secondary50 = Color(0xFF7A7289);
  static const Color secondary60 = Color(0xFF958DA5);
  static const Color secondary70 = Color(0xFFB0A7C0);
  static const Color secondary80 = Color(0xFFCCC2DC);
  static const Color secondary90 = Color(0xFFE8DEF8);
  static const Color secondary95 = Color(0xFFF3EDFF);
  static const Color secondary99 = Color(0xFFFEFBFF);
  static const Color secondary100 = Color(0xFFFFFFFF);

  // Tertiary: Reddish-brown palette
  static const Color tertiary0 = Color(0xFF000000);
  static const Color tertiary10 = Color(0xFF31111D);
  static const Color tertiary20 = Color(0xFF492532);
  static const Color tertiary30 = Color(0xFF633B48);
  static const Color tertiary40 = Color(0xFF7D5260);
  static const Color tertiary50 = Color(0xFF986977);
  static const Color tertiary60 = Color(0xFFB58392);
  static const Color tertiary70 = Color(0xFFD29DA8);
  static const Color tertiary80 = Color(0xFFEFB8C8);
  static const Color tertiary90 = Color(0xFFFFD8E4);
  static const Color tertiary95 = Color(0xFFFFECF1);
  static const Color tertiary99 = Color(0xFFFFFBFF);
  static const Color tertiary100 = Color(0xFFFFFFFF);

  // Error: Red palette
  static const Color error0 = Color(0xFF000000);
  static const Color error10 = Color(0xFF410E0B);
  static const Color error20 = Color(0xFF601410);
  static const Color error30 = Color(0xFF8C1D18);
  static const Color error40 = Color(0xFFB3261E);
  static const Color error50 = Color(0xFFDC362E);
  static const Color error60 = Color(0xFFE46962);
  static const Color error70 = Color(0xFFEC928E);
  static const Color error80 = Color(0xFFF2B8B5);
  static const Color error90 = Color(0xFFF9DEDC);
  static const Color error95 = Color(0xFFFCEEEE);
  static const Color error99 = Color(0xFFFEFBFF);
  static const Color error100 = Color(0xFFFFFFFF);

  // Neutral: Gray palette
  static const Color neutral0 = Color(0xFF000000);
  static const Color neutral10 = Color(0xFF1C1B1F);
  static const Color neutral20 = Color(0xFF313033);
  static const Color neutral30 = Color(0xFF484649);
  static const Color neutral40 = Color(0xFF605D62);
  static const Color neutral50 = Color(0xFF787579);
  static const Color neutral60 = Color(0xFF939094);
  static const Color neutral70 = Color(0xFFAEAAAE);
  static const Color neutral80 = Color(0xFFC9C5CA);
  static const Color neutral90 = Color(0xFFE6E1E5);
  static const Color neutral95 = Color(0xFFF4EFF4);
  static const Color neutral99 = Color(0xFFFEFBFF);
  static const Color neutral100 = Color(0xFFFFFFFF);

  // Neutral Variant: Lighter gray palette
  static const Color neutralVariant0 = Color(0xFF000000);
  static const Color neutralVariant10 = Color(0xFF1D1A22);
  static const Color neutralVariant20 = Color(0xFF322F37);
  static const Color neutralVariant30 = Color(0xFF49454F);
  static const Color neutralVariant40 = Color(0xFF605D66);
  static const Color neutralVariant50 = Color(0xFF79747E);
  static const Color neutralVariant60 = Color(0xFF938F99);
  static const Color neutralVariant70 = Color(0xFFAEA9B4);
  static const Color neutralVariant80 = Color(0xFFCAC4D0);
  static const Color neutralVariant90 = Color(0xFFE7E0EC);
  static const Color neutralVariant95 = Color(0xFFF5EEFA);
  static const Color neutralVariant99 = Color(0xFFFEFBFF);
  static const Color neutralVariant100 = Color(0xFFFFFFFF);

  // Light Theme Color Scheme
  static const ColorScheme lightColorScheme = ColorScheme(
    brightness: Brightness.light,
    primary: primary40,
    onPrimary: primary100,
    primaryContainer: primary90,
    onPrimaryContainer: primary10,
    secondary: secondary40,
    onSecondary: secondary100,
    secondaryContainer: secondary90,
    onSecondaryContainer: secondary10,
    tertiary: tertiary40,
    onTertiary: tertiary100,
    tertiaryContainer: tertiary90,
    onTertiaryContainer: tertiary10,
    error: error40,
    onError: error100,
    errorContainer: error90,
    onErrorContainer: error10,
    surface: neutral99,
    onSurface: neutral100,
    surfaceContainerHighest: neutralVariant90,
    onSurfaceVariant: neutralVariant30,
    outline: neutralVariant50,
    outlineVariant: neutralVariant80,
    shadow: neutral0,
    scrim: neutral0,
    inverseSurface: neutral20,
    onInverseSurface: neutral95,
    inversePrimary: primary80,
    surfaceTint: primary40,
  );

  // Dark Theme Color Scheme
  static const ColorScheme darkColorScheme = ColorScheme(
    brightness: Brightness.dark,
    primary: primary80,
    onPrimary: primary20,
    primaryContainer: primary30,
    onPrimaryContainer: primary90,
    secondary: secondary80,
    onSecondary: secondary20,
    secondaryContainer: secondary30,
    onSecondaryContainer: secondary90,
    tertiary: tertiary80,
    onTertiary: tertiary20,
    tertiaryContainer: tertiary30,
    onTertiaryContainer: tertiary90,
    error: error80,
    onError: error20,
    errorContainer: error30,
    onErrorContainer: error90,
    surface: neutral10,
    onSurface: neutral100,
    surfaceContainerHighest: neutralVariant30,
    onSurfaceVariant: neutralVariant80,
    outline: neutralVariant60,
    outlineVariant: neutralVariant30,
    shadow: neutral0,
    scrim: neutral0,
    inverseSurface: neutral90,
    onInverseSurface: neutral20,
    inversePrimary: primary40,
    surfaceTint: primary80,
  );

  // Surface elevation colors for light theme
  static Color getSurfaceElevation(Color baseSurface, int elevation) {
    switch (elevation) {
      case 1:
        return Color.lerp(baseSurface, primary40, 0.05)!;
      case 2:
        return Color.lerp(baseSurface, primary40, 0.08)!;
      case 3:
        return Color.lerp(baseSurface, primary40, 0.11)!;
      case 4:
        return Color.lerp(baseSurface, primary40, 0.12)!;
      case 5:
        return Color.lerp(baseSurface, primary40, 0.14)!;
      default:
        return baseSurface;
    }
  }

  // Legacy color mappings for backward compatibility
  static const Color primary = primary40;
  static const Color primaryVariant = primary30;
  static const Color secondary = secondary40;
  static const Color secondaryVariant = secondary30;
  static const Color background = neutral99;
  static const Color surface = neutral99;
  static const Color cardBackground = neutral99;
  static const Color onPrimary = primary100;
  static const Color onSecondary = secondary100;
  static const Color onBackground = neutral10;
  static const Color onSurface = neutral10;
  static const Color textPrimary = neutral10;
  static const Color textSecondary = neutral40;
  static const Color textHint = neutral60;
  static const Color success = Color(0xFF4CAF50);
  static const Color warning = Color(0xFFFF9800);
  static const Color error = error40;
  static const Color info = primary40;
  static const Color timerRunning = Color(0xFF4CAF50);
  static const Color timerPaused = Color(0xFFFF9800);
  static const Color timerStopped = error40;
  static const Color favorite = Color(0xFFFFD700);
  static const Color border = neutralVariant50;
  static const Color divider = neutralVariant50;

  static const LinearGradient lightBackgroundGradient = LinearGradient(
    colors: [
      Color(0xFF0C1D4D),
      Color(0xFF214ECC),
    ],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  static const LinearGradient darkBackgroundGradient = LinearGradient(
    colors: [
      Color(0xFF000000),
      Color(0xFF292929),
    ],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
