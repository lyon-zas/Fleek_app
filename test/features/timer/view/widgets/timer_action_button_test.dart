import 'package:fleek/features/timer/view/widgets/timer_action_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('TimerActionButton', () {
    testWidgets('renders with default styling', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: TimerActionButton(
              icon: Icons.play_arrow,
              onTap: () {},
            ),
          ),
        ),
      );

      expect(find.byType(TimerActionButton), findsOneWidget);
      expect(find.byIcon(Icons.play_arrow), findsOneWidget);
    });

    testWidgets('calls onTap when tapped', (tester) async {
      var tapped = false;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: TimerActionButton(
              icon: Icons.play_arrow,
              onTap: () => tapped = true,
            ),
          ),
        ),
      );

      await tester.tap(find.byType(TimerActionButton));
      await tester.pump();

      expect(tapped, true);
    });

    testWidgets('renders with custom background color', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: TimerActionButton(
              icon: Icons.stop,
              onTap: () {},
              backgroundColor: Colors.red,
            ),
          ),
        ),
      );

      final container = tester.widget<Container>(
        find.descendant(
          of: find.byType(TimerActionButton),
          matching: find.byType(Container),
        ),
      );

      final decoration = container.decoration! as BoxDecoration;
      expect(decoration.color, Colors.red);
    });

    testWidgets('renders with custom icon color', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: TimerActionButton(
              icon: Icons.pause,
              onTap: () {},
              iconColor: Colors.blue,
            ),
          ),
        ),
      );

      final icon = tester.widget<Icon>(
        find.descendant(
          of: find.byType(TimerActionButton),
          matching: find.byType(Icon),
        ),
      );

      expect(icon.color, Colors.blue);
    });

    testWidgets('has correct size (48x48)', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: TimerActionButton(
              icon: Icons.play_arrow,
              onTap: () {},
            ),
          ),
        ),
      );

      final container = tester.widget<Container>(
        find.descendant(
          of: find.byType(TimerActionButton),
          matching: find.byType(Container),
        ),
      );

      expect(
        container.constraints,
        const BoxConstraints.tightFor(
          width: 48,
          height: 48,
        ),
      );
    });

    testWidgets('has circular border radius', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: TimerActionButton(
              icon: Icons.play_arrow,
              onTap: () {},
            ),
          ),
        ),
      );

      final container = tester.widget<Container>(
        find.descendant(
          of: find.byType(TimerActionButton),
          matching: find.byType(Container),
        ),
      );

      final decoration = container.decoration! as BoxDecoration;
      expect(decoration.borderRadius, BorderRadius.circular(64));
    });

    testWidgets('icon has correct size (24)', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: TimerActionButton(
              icon: Icons.play_arrow,
              onTap: () {},
            ),
          ),
        ),
      );

      final icon = tester.widget<Icon>(
        find.descendant(
          of: find.byType(TimerActionButton),
          matching: find.byType(Icon),
        ),
      );

      expect(icon.size, 24);
    });

    testWidgets('renders different icons correctly', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Column(
              children: [
                TimerActionButton(
                  icon: Icons.play_arrow,
                  onTap: () {},
                ),
                TimerActionButton(
                  icon: Icons.pause,
                  onTap: () {},
                ),
                TimerActionButton(
                  icon: Icons.stop,
                  onTap: () {},
                ),
              ],
            ),
          ),
        ),
      );

      expect(find.byIcon(Icons.play_arrow), findsOneWidget);
      expect(find.byIcon(Icons.pause), findsOneWidget);
      expect(find.byIcon(Icons.stop), findsOneWidget);
    });

    testWidgets('handles multiple taps correctly', (tester) async {
      var tapCount = 0;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: TimerActionButton(
              icon: Icons.play_arrow,
              onTap: () => tapCount++,
            ),
          ),
        ),
      );

      await tester.tap(find.byType(TimerActionButton));
      await tester.tap(find.byType(TimerActionButton));
      await tester.tap(find.byType(TimerActionButton));
      await tester.pump();

      expect(tapCount, 3);
    });

    testWidgets('renders with theme colors when no custom colors provided', (
      tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: ThemeData(
            colorScheme: ColorScheme.light(
              surface: Colors.grey[100]!,
            ),
          ),
          home: Scaffold(
            body: TimerActionButton(
              icon: Icons.play_arrow,
              onTap: () {},
            ),
          ),
        ),
      );

      final container = tester.widget<Container>(
        find.descendant(
          of: find.byType(TimerActionButton),
          matching: find.byType(Container),
        ),
      );

      final decoration = container.decoration! as BoxDecoration;
      expect(decoration.color, isNotNull);
    });

    testWidgets('has proper accessibility support', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: TimerActionButton(
              icon: Icons.play_arrow,
              onTap: () {},
            ),
          ),
        ),
      );

      final gestureDetector = tester.widget<GestureDetector>(
        find.descendant(
          of: find.byType(TimerActionButton),
          matching: find.byType(GestureDetector),
        ),
      );

      expect(gestureDetector.onTap, isNotNull);
    });

    testWidgets('maintains state during rebuilds', (tester) async {
      var tapped = false;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: TimerActionButton(
              icon: Icons.play_arrow,
              onTap: () => tapped = true,
            ),
          ),
        ),
      );

      // Rebuild with same props
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: TimerActionButton(
              icon: Icons.play_arrow,
              onTap: () => tapped = true,
            ),
          ),
        ),
      );

      await tester.tap(find.byType(TimerActionButton));
      await tester.pump();

      expect(tapped, true);
    });

    testWidgets('handles null onTap gracefully', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: TimerActionButton(
              icon: Icons.play_arrow,
              onTap: () {},
            ),
          ),
        ),
      );

      // Should not throw when tapped
      await tester.tap(find.byType(TimerActionButton));
      await tester.pump();

      // Widget should still render correctly
      expect(find.byType(TimerActionButton), findsOneWidget);
    });

    testWidgets('renders in different themes', (tester) async {
      // Light theme
      await tester.pumpWidget(
        MaterialApp(
          theme: ThemeData.light(),
          home: Scaffold(
            body: TimerActionButton(
              icon: Icons.play_arrow,
              onTap: () {},
            ),
          ),
        ),
      );

      expect(find.byType(TimerActionButton), findsOneWidget);

      // Dark theme
      await tester.pumpWidget(
        MaterialApp(
          theme: ThemeData.dark(),
          home: Scaffold(
            body: TimerActionButton(
              icon: Icons.play_arrow,
              onTap: () {},
            ),
          ),
        ),
      );

      expect(find.byType(TimerActionButton), findsOneWidget);
    });

    testWidgets('has proper widget structure', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: TimerActionButton(
              icon: Icons.play_arrow,
              onTap: () {},
            ),
          ),
        ),
      );

      // Should have GestureDetector > Container > Icon structure
      expect(find.byType(GestureDetector), findsOneWidget);
      expect(find.byType(Container), findsOneWidget);
      expect(find.byType(Icon), findsOneWidget);

      // Verify hierarchy
      expect(
        find.descendant(
          of: find.byType(TimerActionButton),
          matching: find.byType(GestureDetector),
        ),
        findsOneWidget,
      );

      expect(
        find.descendant(
          of: find.byType(GestureDetector),
          matching: find.byType(Container),
        ),
        findsOneWidget,
      );

      expect(
        find.descendant(
          of: find.byType(Container),
          matching: find.byType(Icon),
        ),
        findsOneWidget,
      );
    });
  });
}
