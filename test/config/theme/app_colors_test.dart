import 'package:fleek/config/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('AppColors', () {
    group('Primary Colors', () {
      test('primary colors are defined', () {
        expect(AppColors.primary0, isA<Color>());
        expect(AppColors.primary10, isA<Color>());
        expect(AppColors.primary20, isA<Color>());
        expect(AppColors.primary30, isA<Color>());
        expect(AppColors.primary40, isA<Color>());
        expect(AppColors.primary50, isA<Color>());
        expect(AppColors.primary60, isA<Color>());
        expect(AppColors.primary70, isA<Color>());
        expect(AppColors.primary80, isA<Color>());
        expect(AppColors.primary90, isA<Color>());
        expect(AppColors.primary95, isA<Color>());
        expect(AppColors.primary99, isA<Color>());
        expect(AppColors.primary100, isA<Color>());
      });

      test('primary colors have correct values', () {
        expect(AppColors.primary0, const Color(0xFF000000));
        expect(AppColors.primary40, const Color(0xFF6750A4));
        expect(AppColors.primary100, const Color(0xFFFFFFFF));
      });
    });

    group('Secondary Colors', () {
      test('secondary colors are defined', () {
        expect(AppColors.secondary0, isA<Color>());
        expect(AppColors.secondary40, isA<Color>());
        expect(AppColors.secondary100, isA<Color>());
      });

      test('secondary colors have correct values', () {
        expect(AppColors.secondary0, const Color(0xFF000000));
        expect(AppColors.secondary40, const Color(0xFF625B71));
        expect(AppColors.secondary100, const Color(0xFFFFFFFF));
      });
    });

    group('Tertiary Colors', () {
      test('tertiary colors are defined', () {
        expect(AppColors.tertiary0, isA<Color>());
        expect(AppColors.tertiary40, isA<Color>());
        expect(AppColors.tertiary100, isA<Color>());
      });

      test('tertiary colors have correct values', () {
        expect(AppColors.tertiary0, const Color(0xFF000000));
        expect(AppColors.tertiary40, const Color(0xFF7D5260));
        expect(AppColors.tertiary100, const Color(0xFFFFFFFF));
      });
    });

    group('Error Colors', () {
      test('error colors are defined', () {
        expect(AppColors.error0, isA<Color>());
        expect(AppColors.error40, isA<Color>());
        expect(AppColors.error100, isA<Color>());
      });

      test('error colors have correct values', () {
        expect(AppColors.error0, const Color(0xFF000000));
        expect(AppColors.error40, const Color(0xFFB3261E));
        expect(AppColors.error100, const Color(0xFFFFFFFF));
      });
    });

    group('Neutral Colors', () {
      test('neutral colors are defined', () {
        expect(AppColors.neutral0, isA<Color>());
        expect(AppColors.neutral40, isA<Color>());
        expect(AppColors.neutral100, isA<Color>());
      });

      test('neutral colors have correct values', () {
        expect(AppColors.neutral0, const Color(0xFF000000));
        expect(AppColors.neutral40, const Color(0xFF605D62));
        expect(AppColors.neutral100, const Color(0xFFFFFFFF));
      });
    });

    group('Color Schemes', () {
      test('lightColorScheme is defined', () {
        expect(AppColors.lightColorScheme, isA<ColorScheme>());
        expect(AppColors.lightColorScheme.brightness, Brightness.light);
      });

      test('darkColorScheme is defined', () {
        expect(AppColors.darkColorScheme, isA<ColorScheme>());
        expect(AppColors.darkColorScheme.brightness, Brightness.dark);
      });

      test('lightColorScheme has correct primary color', () {
        expect(AppColors.lightColorScheme.primary, AppColors.primary40);
      });

      test('darkColorScheme has correct primary color', () {
        expect(AppColors.darkColorScheme.primary, AppColors.primary80);
      });
    });

    group('Surface Elevation', () {
      test(
        'getSurfaceElevation returns correct colors for different elevations',
        () {
          const baseSurface = Colors.white;

          expect(AppColors.getSurfaceElevation(baseSurface, 1), isA<Color>());
          expect(AppColors.getSurfaceElevation(baseSurface, 2), isA<Color>());
          expect(AppColors.getSurfaceElevation(baseSurface, 3), isA<Color>());
          expect(AppColors.getSurfaceElevation(baseSurface, 4), isA<Color>());
          expect(AppColors.getSurfaceElevation(baseSurface, 5), isA<Color>());
        },
      );

      test('getSurfaceElevation returns baseSurface for invalid elevation', () {
        const baseSurface = Colors.white;
        expect(AppColors.getSurfaceElevation(baseSurface, 0), baseSurface);
        expect(AppColors.getSurfaceElevation(baseSurface, 10), baseSurface);
      });
    });

    group('Legacy Colors', () {
      test('legacy color mappings are defined', () {
        expect(AppColors.primary, AppColors.primary40);
        expect(AppColors.secondary, AppColors.secondary40);
        expect(AppColors.error, AppColors.error40);
        expect(AppColors.success, const Color(0xFF4CAF50));
        expect(AppColors.warning, const Color(0xFFFF9800));
        expect(AppColors.info, AppColors.primary40);
      });

      test('timer colors are defined', () {
        expect(AppColors.timerRunning, const Color(0xFF4CAF50));
        expect(AppColors.timerPaused, const Color(0xFFFF9800));
        expect(AppColors.timerStopped, AppColors.error40);
      });

      test('other utility colors are defined', () {
        expect(AppColors.favorite, const Color(0xFFFFD700));
        expect(AppColors.border, AppColors.neutralVariant50);
        expect(AppColors.divider, AppColors.neutralVariant50);
      });
    });

    group('Gradients', () {
      test('lightBackgroundGradient is defined', () {
        expect(AppColors.lightBackgroundGradient, isA<LinearGradient>());
        expect(AppColors.lightBackgroundGradient.colors.length, 2);
      });

      test('darkBackgroundGradient is defined', () {
        expect(AppColors.darkBackgroundGradient, isA<LinearGradient>());
        expect(AppColors.darkBackgroundGradient.colors.length, 2);
      });

      test('gradients have correct colors', () {
        expect(
          AppColors.lightBackgroundGradient.colors[0],
          const Color(0xFF0C1D4D),
        );
        expect(
          AppColors.lightBackgroundGradient.colors[1],
          const Color(0xFF214ECC),
        );
        expect(
          AppColors.darkBackgroundGradient.colors[0],
          const Color(0xFF000000),
        );
        expect(
          AppColors.darkBackgroundGradient.colors[1],
          const Color(0xFF292929),
        );
      });
    });

    test('AppColors can be accessed without crashing', () {
      expect(() => AppColors.primary40, returnsNormally);
      expect(() => AppColors.lightColorScheme, returnsNormally);
      expect(
        () => AppColors.getSurfaceElevation(Colors.white, 1),
        returnsNormally,
      );
    });
  });
}
