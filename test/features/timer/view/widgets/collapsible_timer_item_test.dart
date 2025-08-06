import 'package:fleek/features/timer/cubit/timer_cubit.dart';
import 'package:fleek/features/timer/models/models.dart';
import 'package:fleek/features/timer/view/widgets/collapsible_timer_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';

void main() {
  group('CollapsibleTimerItem', () {
    late Timer testTimer;
    late TimerCubit timerCubit;

    setUpAll(() async {
      // Initialize HydratedBloc storage for testing with mock storage
      HydratedBloc.storage = await HydratedStorage.build(
        storageDirectory: MockHydratedStorageDirectory(),
      );
    });

    setUp(() {
      testTimer = Timer.create(
        projectId: 'project-1',
        taskId: 'task-1',
        description: 'Test timer description',
      );
      timerCubit = TimerCubit();
    });

    tearDown(() {
      timerCubit.close();
    });

    Widget buildTestWidget(Widget child) {
      return MaterialApp(
        home: BlocProvider<TimerCubit>.value(
          value: timerCubit,
          child: Scaffold(
            body: child,
          ),
        ),
      );
    }

    testWidgets('renders timer item with basic information', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        buildTestWidget(CollapsibleTimerItem(timer: testTimer)),
      );

      expect(find.byType(CollapsibleTimerItem), findsOneWidget);
    });

    testWidgets('renders completed timer', (WidgetTester tester) async {
      final completedTimer = testTimer.copyWith(
        status: TimerStatus.completed,
        completedAt: DateTime.now(),
        totalTime: const Duration(hours: 2, minutes: 30),
      );

      await tester.pumpWidget(
        buildTestWidget(CollapsibleTimerItem(timer: completedTimer)),
      );

      expect(find.byType(CollapsibleTimerItem), findsOneWidget);
    });

    testWidgets('renders running timer', (WidgetTester tester) async {
      final runningTimer = testTimer.copyWith(
        status: TimerStatus.running,
      );

      await tester.pumpWidget(
        buildTestWidget(CollapsibleTimerItem(timer: runningTimer)),
      );

      expect(find.byType(CollapsibleTimerItem), findsOneWidget);
    });

    testWidgets('renders paused timer', (WidgetTester tester) async {
      final pausedTimer = testTimer.copyWith(
        status: TimerStatus.paused,
        startedAt: DateTime.now(),
        pausedAt: DateTime.now(),
      );

      await tester.pumpWidget(
        buildTestWidget(CollapsibleTimerItem(timer: pausedTimer)),
      );

      expect(find.byType(CollapsibleTimerItem), findsOneWidget);
    });

    testWidgets('renders with custom timer data', (WidgetTester tester) async {
      final customTimer = Timer.create(
        projectId: 'custom-project',
        taskId: 'custom-task',
        description: 'Custom timer with long description for testing purposes',
      );

      await tester.pumpWidget(
        buildTestWidget(CollapsibleTimerItem(timer: customTimer)),
      );

      expect(find.byType(CollapsibleTimerItem), findsOneWidget);
    });

    testWidgets('renders with different timer statuses', (
      WidgetTester tester,
    ) async {
      final statuses = [
        TimerStatus.stopped,
        TimerStatus.running,
        TimerStatus.paused,
        TimerStatus.completed,
      ];

      for (final status in statuses) {
        final timerWithStatus = testTimer.copyWith(status: status);

        await tester.pumpWidget(
          buildTestWidget(CollapsibleTimerItem(timer: timerWithStatus)),
        );

        expect(find.byType(CollapsibleTimerItem), findsOneWidget);
        await tester.pump();
      }
    });

    testWidgets('renders with long description', (WidgetTester tester) async {
      final longDescriptionTimer = testTimer.copyWith(
        description:
            '''This is a very long timer description that should be handled properly by the UI components and should not cause any layout issues or overflow problems''',
      );

      await tester.pumpWidget(
        buildTestWidget(CollapsibleTimerItem(timer: longDescriptionTimer)),
      );

      expect(find.byType(CollapsibleTimerItem), findsOneWidget);
    });

    testWidgets('renders with empty description', (WidgetTester tester) async {
      final emptyDescriptionTimer = testTimer.copyWith(description: '');

      await tester.pumpWidget(
        buildTestWidget(CollapsibleTimerItem(timer: emptyDescriptionTimer)),
      );

      expect(find.byType(CollapsibleTimerItem), findsOneWidget);
    });

    testWidgets('renders with very long duration', (WidgetTester tester) async {
      final longDurationTimer = testTimer.copyWith(
        status: TimerStatus.completed,
        completedAt: DateTime.now(),
        totalTime: const Duration(days: 30, hours: 12, minutes: 45),
      );

      await tester.pumpWidget(
        buildTestWidget(CollapsibleTimerItem(timer: longDurationTimer)),
      );

      expect(find.byType(CollapsibleTimerItem), findsOneWidget);
    });

    testWidgets('renders with zero duration', (WidgetTester tester) async {
      final zeroDurationTimer = testTimer.copyWith(
        status: TimerStatus.completed,
        completedAt: DateTime.now(),
        totalTime: Duration.zero,
      );

      await tester.pumpWidget(
        buildTestWidget(CollapsibleTimerItem(timer: zeroDurationTimer)),
      );

      expect(find.byType(CollapsibleTimerItem), findsOneWidget);
    });
  });
}

// Mock storage directory for testing
class MockHydratedStorageDirectory implements HydratedStorageDirectory {
  @override
  String get path => '/tmp/mock_storage';

  Future<bool> get exists async => true;

  Future<void> create({bool recursive = false}) async {}

  Future<void> delete({bool recursive = false}) async {}
}
