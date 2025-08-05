import 'package:bloc_test/bloc_test.dart';
import 'package:fleek/features/timer/timer.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('CollapsibleTimerCubit', () {
    late CollapsibleTimerCubit collapsibleTimerCubit;
    late Timer testTimer;

    setUp(() {
      testTimer = Timer.create(
        description: 'Test Timer',
        projectId: 'project-1',
        taskId: 'task-1',
      );
      collapsibleTimerCubit = CollapsibleTimerCubit(timer: testTimer);
    });

    tearDown(() {
      collapsibleTimerCubit.close();
    });

    test('initial state is correct', () {
      expect(collapsibleTimerCubit.state, const CollapsibleTimerState());
    });

    group('Toggle Expanded', () {
      blocTest<CollapsibleTimerCubit, CollapsibleTimerState>(
        'emits state with expanded true when toggleExpanded is collapsed',
        build: () => collapsibleTimerCubit,
        act: (cubit) => cubit.toggleExpanded(),
        expect: () => [
          const CollapsibleTimerState(isExpanded: true),
        ],
      );

      blocTest<CollapsibleTimerCubit, CollapsibleTimerState>(
        'emits state with expanded false when toggleExpanded is expanded',
        build: () => collapsibleTimerCubit,
        seed: () => const CollapsibleTimerState(isExpanded: true),
        act: (cubit) => cubit.toggleExpanded(),
        expect: () => [
          const CollapsibleTimerState(),
        ],
      );

      test('toggles expanded state correctly', () {
        expect(collapsibleTimerCubit.state.isExpanded, false);

        collapsibleTimerCubit.toggleExpanded();
        expect(collapsibleTimerCubit.state.isExpanded, true);

        collapsibleTimerCubit.toggleExpanded();
        expect(collapsibleTimerCubit.state.isExpanded, false);
      });
    });

    group('Timer Actions', () {
      test('startTimer method exists', () {
        expect(collapsibleTimerCubit.startTimer, isA<Function>());
      });

      test('pauseTimer method exists', () {
        expect(collapsibleTimerCubit.pauseTimer, isA<Function>());
      });

      test('stopTimer method exists', () {
        expect(collapsibleTimerCubit.stopTimer, isA<Function>());
      });
    });

    group('Formatting Methods', () {
      test('formatDuration formats duration correctly', () {
        const duration = Duration(hours: 2, minutes: 30, seconds: 45);
        final formatted = collapsibleTimerCubit.formatDuration(duration);
        expect(formatted, '02:30:45');
      });

      test('formatDuration handles zero duration', () {
        const duration = Duration.zero;
        final formatted = collapsibleTimerCubit.formatDuration(duration);
        expect(formatted, '00:00');
      });

      test('formatDuration handles large duration', () {
        const duration = Duration(hours: 25, minutes: 61, seconds: 61);
        final formatted = collapsibleTimerCubit.formatDuration(duration);
        expect(formatted, '26:02:01');
      });

      test('formatDate formats date correctly', () {
        final date = DateTime(2024, 1, 15);
        final formatted = collapsibleTimerCubit.formatDate(date);
        expect(formatted, '15.01.2024');
      });

      test('formatTime formats time correctly', () {
        final time = DateTime(2024, 1, 15, 14, 30, 45);
        final formatted = collapsibleTimerCubit.formatTime(time);
        expect(formatted, '14:30');
      });

      test('formatTime handles midnight', () {
        final time = DateTime(2024, 1, 15);
        final formatted = collapsibleTimerCubit.formatTime(time);
        expect(formatted, '00:00');
      });

      test('formatTime handles noon', () {
        final time = DateTime(2024, 1, 15, 12);
        final formatted = collapsibleTimerCubit.formatTime(time);
        expect(formatted, '12:00');
      });

      test('getDayName returns correct day name', () {
        final monday = DateTime(2024, 1, 15); // Monday
        final tuesday = DateTime(2024, 1, 16); // Tuesday
        final wednesday = DateTime(2024, 1, 17); // Wednesday
        final thursday = DateTime(2024, 1, 18); // Thursday
        final friday = DateTime(2024, 1, 19); // Friday
        final saturday = DateTime(2024, 1, 20); // Saturday
        final sunday = DateTime(2024, 1, 21); // Sunday

        expect(collapsibleTimerCubit.getDayName(monday), 'Monday');
        expect(collapsibleTimerCubit.getDayName(tuesday), 'Tuesday');
        expect(collapsibleTimerCubit.getDayName(wednesday), 'Wednesday');
        expect(collapsibleTimerCubit.getDayName(thursday), 'Thursday');
        expect(collapsibleTimerCubit.getDayName(friday), 'Friday');
        expect(collapsibleTimerCubit.getDayName(saturday), 'Saturday');
        expect(collapsibleTimerCubit.getDayName(sunday), 'Sunday');
      });
    });

    group('Read More Functionality', () {
      test('shouldShowReadMore returns false for short description', () {
        final shortTimer = testTimer.copyWith(
          description: 'Short description',
        );
        final cubit = CollapsibleTimerCubit(timer: shortTimer);

        expect(cubit.shouldShowReadMore, false);
        cubit.close();
      });

      test('shouldShowReadMore returns true for long description', () {
        final longDescription = 'A' * 101; // 101 characters (more than 100)
        final longTimer = testTimer.copyWith(
          description: longDescription,
        );
        final cubit = CollapsibleTimerCubit(timer: longTimer);

        expect(cubit.shouldShowReadMore, true);
        cubit.close();
      });

      test('shouldShowReadMore returns false for empty description', () {
        final emptyTimer = testTimer.copyWith(description: '');
        final cubit = CollapsibleTimerCubit(timer: emptyTimer);

        expect(cubit.shouldShowReadMore, false);
        cubit.close();
      });
    });

    group('State Copying', () {
      test('copyWith creates new state with updated values', () {
        const initialState = CollapsibleTimerState();
        final updatedState = initialState.copyWith(isExpanded: true);

        expect(updatedState.isExpanded, true);
      });

      test('copyWith preserves original values when not specified', () {
        const initialState = CollapsibleTimerState(isExpanded: true);
        final updatedState = initialState.copyWith();

        expect(updatedState.isExpanded, true);
      });
    });

    group('Equality', () {
      test('states with same values are equal', () {
        const state1 = CollapsibleTimerState(isExpanded: true);
        const state2 = CollapsibleTimerState(isExpanded: true);

        expect(state1, equals(state2));
      });

      test('states with different values are not equal', () {
        const state1 = CollapsibleTimerState(isExpanded: true);
        const state2 = CollapsibleTimerState();

        expect(state1, isNot(equals(state2)));
      });
    });

    group('Edge Cases', () {
      test('handles timer with empty description', () {
        final emptyDescTimer = testTimer.copyWith(description: '');
        final cubit = CollapsibleTimerCubit(timer: emptyDescTimer);

        expect(cubit.timer.description, '');
        expect(cubit.shouldShowReadMore, false);
        cubit.close();
      });

      test('handles timer with empty description', () {
        final emptyDescTimer = testTimer.copyWith(description: '');
        final cubit = CollapsibleTimerCubit(timer: emptyDescTimer);

        expect(cubit.timer.description, '');
        expect(cubit.shouldShowReadMore, false);
        cubit.close();
      });

      test('handles timer with very long description', () {
        final veryLongDescription = 'A' * 1000;
        final longDescTimer = testTimer.copyWith(
          description: veryLongDescription,
        );
        final cubit = CollapsibleTimerCubit(timer: longDescTimer);

        expect(cubit.timer.description, veryLongDescription);
        expect(cubit.shouldShowReadMore, true);
        cubit.close();
      });

      test('handles timer with special characters in description', () {
        const specialDescription = r'Test Description with symbols @#$%';
        final specialDescTimer = testTimer.copyWith(
          description: specialDescription,
        );
        final cubit = CollapsibleTimerCubit(timer: specialDescTimer);

        expect(cubit.timer.description, specialDescription);
        expect(cubit.shouldShowReadMore, false);
        cubit.close();
      });
    });

    group('Timer Status Handling', () {
      test('handles running timer status', () {
        final runningTimer = testTimer.copyWith(status: TimerStatus.running);
        final cubit = CollapsibleTimerCubit(timer: runningTimer);

        expect(cubit.timer.status, TimerStatus.running);
        cubit.close();
      });

      test('handles paused timer status', () {
        final pausedTimer = testTimer.copyWith(status: TimerStatus.paused);
        final cubit = CollapsibleTimerCubit(timer: pausedTimer);

        expect(cubit.timer.status, TimerStatus.paused);
        cubit.close();
      });

      test('handles completed timer status', () {
        final completedTimer = testTimer.copyWith(
          status: TimerStatus.completed,
          completedAt: DateTime.now(),
        );
        final cubit = CollapsibleTimerCubit(timer: completedTimer);

        expect(cubit.timer.status, TimerStatus.completed);
        expect(cubit.timer.completedAt, isNotNull);
        cubit.close();
      });

      test('handles stopped timer status', () {
        final stoppedTimer = testTimer.copyWith(status: TimerStatus.stopped);
        final cubit = CollapsibleTimerCubit(timer: stoppedTimer);

        expect(cubit.timer.status, TimerStatus.stopped);
        cubit.close();
      });
    });
  });
}
