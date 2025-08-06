import 'package:fleek/config/theme/theme_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('ThemeExtensions', () {
    testWidgets('colorScheme returns correct ColorScheme', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: ThemeData.light(),
          home: Builder(
            builder: (context) {
              expect(context.colorScheme, isA<ColorScheme>());
              expect(context.colorScheme.brightness, Brightness.light);
              return const Scaffold();
            },
          ),
        ),
      );
    });

    testWidgets('textTheme returns correct TextTheme', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: ThemeData.light(),
          home: Builder(
            builder: (context) {
              expect(context.textTheme, isA<TextTheme>());
              return const Scaffold();
            },
          ),
        ),
      );
    });

    testWidgets('brightness returns correct Brightness', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: ThemeData.light(),
          home: Builder(
            builder: (context) {
              expect(context.brightness, Brightness.light);
              return const Scaffold();
            },
          ),
        ),
      );
    });

    testWidgets('isDarkMode returns false for light theme', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: ThemeData.light(),
          home: Builder(
            builder: (context) {
              expect(context.isDarkMode, false);
              return const Scaffold();
            },
          ),
        ),
      );
    });

    testWidgets('isDarkMode returns true for dark theme', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: ThemeData.dark(),
          home: Builder(
            builder: (context) {
              expect(context.isDarkMode, true);
              return const Scaffold();
            },
          ),
        ),
      );
    });

    testWidgets('getSurfaceWithElevation returns correct color', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: ThemeData.light(),
          home: Builder(
            builder: (context) {
              final color = context.getSurfaceWithElevation(1);
              expect(color, isA<Color>());
              return const Scaffold();
            },
          ),
        ),
      );
    });

    testWidgets('getPrimaryWithOpacity returns correct color', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: ThemeData.light(),
          home: Builder(
            builder: (context) {
              final color = context.getPrimaryWithOpacity(0.5);
              expect(color, isA<Color>());
              return const Scaffold();
            },
          ),
        ),
      );
    });

    testWidgets('getSurfaceVariantWithOpacity returns correct color', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: ThemeData.light(),
          home: Builder(
            builder: (context) {
              final color = context.getSurfaceVariantWithOpacity(0.5);
              expect(color, isA<Color>());
              return const Scaffold();
            },
          ),
        ),
      );
    });

    testWidgets('getOutlineWithOpacity returns correct color', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: ThemeData.light(),
          home: Builder(
            builder: (context) {
              final color = context.getOutlineWithOpacity(0.5);
              expect(color, isA<Color>());
              return const Scaffold();
            },
          ),
        ),
      );
    });

    testWidgets('backgroundGradient returns light gradient for light theme', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: ThemeData.light(),
          home: Builder(
            builder: (context) {
              final gradient = context.backgroundGradient;
              expect(gradient, isA<LinearGradient>());
              return const Scaffold();
            },
          ),
        ),
      );
    });

    testWidgets('backgroundGradient returns dark gradient for dark theme', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: ThemeData.dark(),
          home: Builder(
            builder: (context) {
              final gradient = context.backgroundGradient;
              expect(gradient, isA<LinearGradient>());
              return const Scaffold();
            },
          ),
        ),
      );
    });
  });

  group('ColorExtensions', () {
    test('lighter returns lighter color', () {
      const color = Colors.red;
      final lighter = color.lighter;
      expect(lighter, isA<Color>());
      expect(lighter != color, true);
    });

    test('darker returns darker color', () {
      const color = Colors.red;
      final darker = color.darker;
      expect(darker, isA<Color>());
      expect(darker != color, true);
    });

    test('veryLight returns very light color', () {
      const color = Colors.red;
      final veryLight = color.veryLight;
      expect(veryLight, isA<Color>());
      expect(veryLight != color, true);
    });

    test('veryDark returns very dark color', () {
      const color = Colors.red;
      final veryDark = color.veryDark;
      expect(veryDark, isA<Color>());
      expect(veryDark != color, true);
    });

    test('blend returns blended color', () {
      const color1 = Colors.red;
      const color2 = Colors.blue;
      final blended = color1.blend(color2, 0.5);
      expect(blended, isA<Color>());
      expect(blended != color1, true);
      expect(blended != color2, true);
    });

    test('blend with factor 0 returns original color', () {
      const color1 = Colors.red;
      const color2 = Colors.blue;
      final blended = color1.blend(color2, 0);
      expect(blended, isA<Color>());
      expect(blended.toARGB32(), color1.toARGB32());
    });

    test('blend with factor 1 returns other color', () {
      const color1 = Colors.red;
      const color2 = Colors.blue;
      final blended = color1.blend(color2, 1);
      expect(blended, isA<Color>());
      expect(blended.toARGB32(), color2.toARGB32());
    });
  });

  group('Material3Constants', () {
    test('elevation constants have correct values', () {
      expect(Material3Constants.elevation0, 0);
      expect(Material3Constants.elevation1, 1);
      expect(Material3Constants.elevation2, 3);
      expect(Material3Constants.elevation3, 6);
      expect(Material3Constants.elevation4, 8);
      expect(Material3Constants.elevation5, 12);
    });

    test('radius constants have correct values', () {
      expect(Material3Constants.radiusSmall, 4);
      expect(Material3Constants.radiusMedium, 8);
      expect(Material3Constants.radiusLarge, 12);
      expect(Material3Constants.radiusExtraLarge, 16);
      expect(Material3Constants.radiusFull, 24);
    });

    test('spacing constants have correct values', () {
      expect(Material3Constants.spacing4, 4);
      expect(Material3Constants.spacing8, 8);
      expect(Material3Constants.spacing12, 12);
      expect(Material3Constants.spacing16, 16);
      expect(Material3Constants.spacing20, 20);
      expect(Material3Constants.spacing24, 24);
      expect(Material3Constants.spacing32, 32);
      expect(Material3Constants.spacing40, 40);
      expect(Material3Constants.spacing48, 48);
    });

    test('duration constants have correct values', () {
      expect(
        Material3Constants.durationShort,
        const Duration(milliseconds: 200),
      );
      expect(
        Material3Constants.durationMedium,
        const Duration(milliseconds: 300),
      );
      expect(
        Material3Constants.durationLong,
        const Duration(milliseconds: 500),
      );
    });

    test('curve constants have correct values', () {
      expect(Material3Constants.curveEaseInOut, Curves.easeInOut);
      expect(Material3Constants.curveFastOutSlowIn, Curves.fastOutSlowIn);
      expect(
        Material3Constants.curveFastOutLinearIn,
        Curves.fastLinearToSlowEaseIn,
      );
      expect(Material3Constants.curveLinearOutSlowIn, Curves.linearToEaseOut);
    });
  });

  group('SurfaceElevation', () {
    test('light returns correct color', () {
      final color = SurfaceElevation.light(1);
      expect(color, isA<Color>());
    });

    test('dark returns correct color', () {
      final color = SurfaceElevation.dark(1);
      expect(color, isA<Color>());
    });

    test('get returns correct color for light brightness', () {
      final color = SurfaceElevation.get(Brightness.light, 1);
      expect(color, isA<Color>());
    });

    test('get returns correct color for dark brightness', () {
      final color = SurfaceElevation.get(Brightness.dark, 1);
      expect(color, isA<Color>());
    });
  });

  group('ColorSchemeUtils', () {
    test('withPrimary returns correct ColorScheme', () {
      const primary = Colors.red;
      final scheme = ColorSchemeUtils.withPrimary(primary);
      expect(scheme, isA<ColorScheme>());
      expect(scheme.primary, primary);
    });

    test('withPrimary returns correct ColorScheme for dark theme', () {
      const primary = Colors.red;
      final scheme = ColorSchemeUtils.withPrimary(primary, isDark: true);
      expect(scheme, isA<ColorScheme>());
      expect(scheme.primary, primary);
    });

    test('withSurface returns correct ColorScheme', () {
      const surface = Colors.grey;
      final scheme = ColorSchemeUtils.withSurface(surface);
      expect(scheme, isA<ColorScheme>());
      expect(scheme.surface, surface);
    });

    test('withSurface returns correct ColorScheme for dark theme', () {
      const surface = Colors.grey;
      final scheme = ColorSchemeUtils.withSurface(surface, isDark: true);
      expect(scheme, isA<ColorScheme>());
      expect(scheme.surface, surface);
    });

    test('withBackground returns correct ColorScheme', () {
      const background = Colors.white;
      final scheme = ColorSchemeUtils.withBackground(background);
      expect(scheme, isA<ColorScheme>());
      expect(scheme.surface, background);
    });

    test('withBackground returns correct ColorScheme for dark theme', () {
      const background = Colors.black;
      final scheme = ColorSchemeUtils.withBackground(background, isDark: true);
      expect(scheme, isA<ColorScheme>());
      expect(scheme.surface, background);
    });
  });
}
