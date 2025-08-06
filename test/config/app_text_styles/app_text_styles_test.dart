import 'package:fleek/config/app_text_styles/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('AppTextStyles', () {
    test('AppTextStyles class exists', () {
      expect(AppTextStyles, isA<Type>());
    });

    test('AppTextStyles can be accessed without crashing', () {
      expect(() => AppTextStyles, returnsNormally);
    });

    test('AppTextStyles has withColor helper method', () {
      expect(AppTextStyles.withColor, isA<Function>());
    });

    test('AppTextStyles has withWeight helper method', () {
      expect(AppTextStyles.withWeight, isA<Function>());
    });

    test('AppTextStyles has withSize helper method', () {
      expect(AppTextStyles.withSize, isA<Function>());
    });

    test('AppTextStyles helper methods can be called', () {
      expect(() => AppTextStyles.withColor, returnsNormally);
      expect(() => AppTextStyles.withWeight, returnsNormally);
      expect(() => AppTextStyles.withSize, returnsNormally);
    });

    test('AppTextStyles helper methods work with TextStyle', () {
      const baseStyle = TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.normal,
      );

      final coloredStyle = AppTextStyles.withColor(baseStyle, Colors.red);
      expect(coloredStyle.color, Colors.red);
      expect(coloredStyle.fontSize, 16.0);

      final weightedStyle = AppTextStyles.withWeight(
        baseStyle,
        FontWeight.bold,
      );
      expect(weightedStyle.fontWeight, FontWeight.bold);
      expect(weightedStyle.fontSize, 16.0);

      final sizedStyle = AppTextStyles.withSize(baseStyle, 20);
      expect(sizedStyle.fontSize, 20.0);
      expect(sizedStyle.fontWeight, FontWeight.normal);
    });

    test('AppTextStyles helper methods preserve other properties', () {
      const baseStyle = TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.normal,
        color: Colors.black,
        letterSpacing: 0.5,
      );

      final coloredStyle = AppTextStyles.withColor(baseStyle, Colors.blue);
      expect(coloredStyle.color, Colors.blue);
      expect(coloredStyle.fontSize, 16.0);
      expect(coloredStyle.fontWeight, FontWeight.normal);
      expect(coloredStyle.letterSpacing, 0.5);

      final weightedStyle = AppTextStyles.withWeight(
        baseStyle,
        FontWeight.w500,
      );
      expect(weightedStyle.fontWeight, FontWeight.w500);
      expect(weightedStyle.fontSize, 16.0);
      expect(weightedStyle.color, Colors.black);
      expect(weightedStyle.letterSpacing, 0.5);

      final sizedStyle = AppTextStyles.withSize(baseStyle, 18);
      expect(sizedStyle.fontSize, 18.0);
      expect(sizedStyle.fontWeight, FontWeight.normal);
      expect(sizedStyle.color, Colors.black);
      expect(sizedStyle.letterSpacing, 0.5);
    });

    test('AppTextStyles helper methods handle null base style', () {
      final coloredStyle = AppTextStyles.withColor(
        const TextStyle(),
        Colors.red,
      );
      expect(coloredStyle.color, Colors.red);

      final weightedStyle = AppTextStyles.withWeight(
        const TextStyle(),
        FontWeight.bold,
      );
      expect(weightedStyle.fontWeight, FontWeight.bold);

      final sizedStyle = AppTextStyles.withSize(const TextStyle(), 20);
      expect(sizedStyle.fontSize, 20.0);
    });
  });
}
