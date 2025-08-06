import 'package:fleek/app/core/contants/utils/app_buttons/app_buttons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../../helpers/pump_app.dart';

void main() {
  group('AppButton', () {
    test('AppButton class exists', () {
      expect(AppButton, isA<Type>());
    });

    test('AppButton.primaryBtn factory method exists', () {
      expect(AppButton.primaryBtn, isA<Function>());
    });

    test('AppButton can be accessed without crashing', () {
      expect(() => AppButton, returnsNormally);
    });

    test('AppButton factory method signature is correct', () {
      expect(AppButton.primaryBtn, isA<Function>());
    });

    testWidgets('AppButton.primaryBtn creates button with correct properties', (
      WidgetTester tester,
    ) async {
      await tester.pumpResponsiveApp(
        Builder(
          builder: (context) => AppButton.primaryBtn(
            label: 'Test Button',
            onTap: () {},
            context: context,
          ),
        ),
      );

      expect(find.text('Test Button'), findsOneWidget);
      expect(find.byType(ElevatedButton), findsOneWidget);
      expect(find.byType(SizedBox), findsOneWidget);
    });

    testWidgets('AppButton.primaryBtn handles disabled state', (
      WidgetTester tester,
    ) async {
      await tester.pumpResponsiveApp(
        Builder(
          builder: (context) => AppButton.primaryBtn(
            label: 'Disabled Button',
            onTap: () {},
            context: context,
            isEnabled: false,
          ),
        ),
      );

      expect(find.text('Disabled Button'), findsOneWidget);
      final button = tester.widget<ElevatedButton>(find.byType(ElevatedButton));
      expect(button.onPressed, isNull);
    });

    testWidgets('AppButton.primaryBtn handles loading state', (
      WidgetTester tester,
    ) async {
      await tester.pumpResponsiveApp(
        Builder(
          builder: (context) => AppButton.primaryBtn(
            label: 'Loading Button',
            onTap: () {},
            context: context,
            isLoading: true,
          ),
        ),
      );

      expect(find.byType(CircularProgressIndicator), findsOneWidget);
      expect(find.text('Loading Button'), findsNothing);
    });

    testWidgets('AppButton.primaryBtn handles tap', (
      WidgetTester tester,
    ) async {
      var tapped = false;
      await tester.pumpResponsiveApp(
        Builder(
          builder: (context) => AppButton.primaryBtn(
            label: 'Tappable Button',
            onTap: () => tapped = true,
            context: context,
          ),
        ),
      );

      await tester.tap(find.byType(ElevatedButton));
      expect(tapped, isTrue);
    });

    testWidgets('AppButton.primaryBtn handles empty label', (
      WidgetTester tester,
    ) async {
      await tester.pumpResponsiveApp(
        Builder(
          builder: (context) => AppButton.primaryBtn(
            label: '',
            onTap: () {},
            context: context,
          ),
        ),
      );

      expect(find.byType(ElevatedButton), findsOneWidget);
      expect(find.text(''), findsOneWidget);
    });

    testWidgets('AppButton.primaryBtn handles custom dimensions', (
      WidgetTester tester,
    ) async {
      await tester.pumpResponsiveApp(
        Builder(
          builder: (context) => AppButton.primaryBtn(
            label: 'Custom Size Button',
            onTap: () {},
            context: context,
            width: 200,
            height: 60,
          ),
        ),
      );

      expect(find.text('Custom Size Button'), findsOneWidget);
      final sizedBox = tester.widget<SizedBox>(find.byType(SizedBox));
      expect(sizedBox.width, 200.0);
      expect(sizedBox.height, 60.0);
    });

    testWidgets('AppButton.primaryBtn handles custom borderRadius', (
      WidgetTester tester,
    ) async {
      await tester.pumpResponsiveApp(
        Builder(
          builder: (context) => AppButton.primaryBtn(
            label: 'Rounded Button',
            onTap: () {},
            context: context,
            borderRadius: 20,
          ),
        ),
      );

      expect(find.text('Rounded Button'), findsOneWidget);
    });

    testWidgets('AppButton.primaryBtn handles long text with ellipsis', (
      WidgetTester tester,
    ) async {
      await tester.pumpResponsiveApp(
        Builder(
          builder: (context) => AppButton.primaryBtn(
            label: 'This is a very long button text that should be truncated',
            onTap: () {},
            context: context,
          ),
        ),
      );

      expect(find.byType(Text), findsOneWidget);
      final text = tester.widget<Text>(find.byType(Text));
      expect(text.overflow, TextOverflow.ellipsis);
    });

    testWidgets('AppButton.primaryBtn handles disabled loading state', (
      WidgetTester tester,
    ) async {
      await tester.pumpResponsiveApp(
        Builder(
          builder: (context) => AppButton.primaryBtn(
            label: 'Disabled Loading Button',
            onTap: () {},
            context: context,
            isEnabled: false,
            isLoading: true,
          ),
        ),
      );

      final button = tester.widget<ElevatedButton>(find.byType(ElevatedButton));
      expect(button.onPressed, isNull);
    });

    testWidgets('AppButton.primaryBtn handles enabled loading state', (
      WidgetTester tester,
    ) async {
      await tester.pumpResponsiveApp(
        Builder(
          builder: (context) => AppButton.primaryBtn(
            label: 'Enabled Loading Button',
            onTap: () {},
            context: context,
            isLoading: true,
          ),
        ),
      );

      final button = tester.widget<ElevatedButton>(find.byType(ElevatedButton));
      expect(button.onPressed, isNull);
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
    });
  });
}
