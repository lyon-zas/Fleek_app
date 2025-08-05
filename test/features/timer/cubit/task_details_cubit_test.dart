import 'package:fleek/features/timer/cubit/task_details_cubit.dart';
import 'package:fleek/features/timer/cubit/timer_cubit.dart';
import 'package:fleek/features/timer/models/models.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockTimerCubit extends Mock implements TimerCubit {}

void main() {
  group('TaskDetailsCubit', () {
    late TaskDetailsCubit taskDetailsCubit;
    late MockTimerCubit mockTimerCubit;
    late Task testTask;
    late Project testProject;
    late Timer activeTimer;
    late Timer completedTimer;

    setUp(() {
      testProject = Project.create(
        name: 'Test Project',
        description: 'Test Description',
        color: '#FF0000',
      );

      testTask = Task.create(
        name: 'Test Task',
        description: 'Test Task Description',
        projectId: testProject.id,
      );

      activeTimer = Timer.create(
        description: 'Active Timer',
        projectId: testProject.id,
        taskId: testTask.id,
      );

      completedTimer =
          Timer.create(
            description: 'Completed Timer',
            projectId: testProject.id,
            taskId: testTask.id,
          ).copyWith(
            status: TimerStatus.completed,
            completedAt: DateTime.now(),
          );

      mockTimerCubit = MockTimerCubit();

      // Mock the timer cubit state
      final mockState = TimerState(
        timers: [activeTimer, completedTimer],
        tasks: [testTask],
        projects: [testProject],
      );

      when(() => mockTimerCubit.state).thenReturn(mockState);
      when(
        () => mockTimerCubit.stream,
      ).thenAnswer((_) => Stream.value(mockState));
      when(
        () => mockTimerCubit.getProjectName(any()),
      ).thenReturn('Test Project');

      taskDetailsCubit = TaskDetailsCubit(
        taskId: testTask.id,
        timerCubit: mockTimerCubit,
      );
    });

    tearDown(() {
      taskDetailsCubit.close();
    });

    test('initial state is correct', () {
      expect(taskDetailsCubit.state.task, testTask);
      expect(taskDetailsCubit.state.activeTimers.length, 1);
      expect(taskDetailsCubit.state.completedTimers.length, 1);
      expect(taskDetailsCubit.state.isLoading, false);
    });

    group('Task Loading', () {
      test('loads task details correctly', () {
        expect(taskDetailsCubit.state.task, testTask);
        expect(taskDetailsCubit.state.task?.name, 'Test Task');
        expect(taskDetailsCubit.state.task?.projectId, testProject.id);
      });
    });

    group('Timer Filtering', () {
      test('separates active and completed timers correctly', () {
        expect(taskDetailsCubit.state.activeTimers.length, 1);
        expect(
          taskDetailsCubit.state.activeTimers.first.description,
          'Active Timer',
        );

        expect(taskDetailsCubit.state.completedTimers.length, 1);
        expect(
          taskDetailsCubit.state.completedTimers.first.description,
          'Completed Timer',
        );
      });
    });

    group('Project Name Resolution', () {
      test('getProjectName returns correct project name', () {
        final projectName = taskDetailsCubit.getProjectName(testProject.id);
        expect(projectName, 'Test Project');
      });

      test('getProjectName returns unknown for non-existent project', () {
        when(() => mockTimerCubit.getProjectName(any())).thenReturn('unknown');
        final projectName = taskDetailsCubit.getProjectName('non-existent-id');
        expect(projectName, 'unknown');
      });
    });

    group('Date Formatting', () {
      test('formatDate formats date correctly', () {
        final date = DateTime(2024, 1, 15);
        final formatted = taskDetailsCubit.formatDate(date);
        expect(formatted, '15/1/2024');
      });

      test('formatDate handles different months', () {
        final january = DateTime(2024, 1, 15);
        final february = DateTime(2024, 2, 15);
        final december = DateTime(2024, 12, 15);

        expect(taskDetailsCubit.formatDate(january), '15/1/2024');
        expect(taskDetailsCubit.formatDate(february), '15/2/2024');
        expect(taskDetailsCubit.formatDate(december), '15/12/2024');
      });

      test('formatDate handles different years', () {
        final date2023 = DateTime(2023, 1, 15);
        final date2024 = DateTime(2024, 1, 15);
        final date2025 = DateTime(2025, 1, 15);

        expect(taskDetailsCubit.formatDate(date2023), '15/1/2023');
        expect(taskDetailsCubit.formatDate(date2024), '15/1/2024');
        expect(taskDetailsCubit.formatDate(date2025), '15/1/2025');
      });
    });

    group('State Updates', () {
      test('updates state when timer data changes', () {
        final newTimer = Timer.create(
          description: 'New Timer',
          projectId: testProject.id,
          taskId: testTask.id,
        ).copyWith(status: TimerStatus.running);

        final newState = TimerState(
          timers: [activeTimer, completedTimer, newTimer],
          tasks: [testTask],
          projects: [testProject],
        );
        when(() => mockTimerCubit.state).thenReturn(newState);

        // Simulate timer data change
        taskDetailsCubit.refreshTaskDetails();

        expect(taskDetailsCubit.state.activeTimers.length, 2);
        expect(taskDetailsCubit.state.completedTimers.length, 1);
      });

      test('maintains state consistency after updates', () {
        expect(taskDetailsCubit.state.task, testTask);
        expect(taskDetailsCubit.state.isLoading, false);

        taskDetailsCubit.refreshTaskDetails();

        expect(taskDetailsCubit.state.task, testTask);
        expect(taskDetailsCubit.state.isLoading, false);
      });
    });

    group('State Copying', () {
      test('copyWith creates new state with updated values', () {
        const initialState = TaskDetailsState(
          isLoading: false,
        );

        final updatedState = initialState.copyWith(
          task: testTask,
          activeTimers: [activeTimer],
          isLoading: true,
        );

        expect(updatedState.task, testTask);
        expect(updatedState.activeTimers.length, 1);
        expect(updatedState.completedTimers.length, 0);
        expect(updatedState.isLoading, true);
      });

      test('copyWith preserves original values when not specified', () {
        final initialState = TaskDetailsState(
          task: testTask,
          activeTimers: [activeTimer],
          completedTimers: [completedTimer],
          isLoading: false,
        );

        final updatedState = initialState.copyWith(isLoading: true);

        expect(updatedState.task, testTask);
        expect(updatedState.activeTimers.length, 1);
        expect(updatedState.completedTimers.length, 1);
        expect(updatedState.isLoading, true);
      });
    });

    group('Equality', () {
      test('states with same values are equal', () {
        final state1 = TaskDetailsState(
          task: testTask,
          activeTimers: [activeTimer],
          completedTimers: [completedTimer],
          isLoading: false,
        );

        final state2 = TaskDetailsState(
          task: testTask,
          activeTimers: [activeTimer],
          completedTimers: [completedTimer],
          isLoading: false,
        );

        expect(state1, equals(state2));
      });

      test('states with different values are not equal', () {
        final state1 = TaskDetailsState(
          task: testTask,
          activeTimers: [activeTimer],
          isLoading: false,
        );

        final state2 = TaskDetailsState(
          task: testTask,
          activeTimers: [activeTimer],
          completedTimers: [completedTimer],
          isLoading: false,
        );

        expect(state1, isNot(equals(state2)));
      });
    });
  });
}
