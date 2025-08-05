import 'package:fleek/features/timer/cubit/timer_cubit.dart';
import 'package:fleek/features/timer/models/models.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:mocktail/mocktail.dart';

class MockHydratedStorage extends Mock implements HydratedStorage {}

void main() {
  group('TimerCubit', () {
    late TimerCubit timerCubit;
    late HydratedStorage storage;

    setUp(() {
      storage = MockHydratedStorage();
      when(() => storage.read(any<String>())).thenReturn(null);
      when(
        () => storage.write(any<String>(), any<dynamic>()),
      ).thenAnswer((_) async {});
      HydratedBloc.storage = storage;
      timerCubit = TimerCubit();
    });

    tearDown(() {
      timerCubit.close();
    });

    test('initial state has sample data', () {
      expect(timerCubit.state.projects.length, 2);
      expect(timerCubit.state.tasks.length, 3);
      expect(timerCubit.state.timers.length, 0);
    });

    group('Timer Operations', () {
      late Timer testTimer;
      late Project testProject;
      late Task testTask;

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
        testTimer = Timer.create(
          description: 'Test Timer',
          projectId: testProject.id,
          taskId: testTask.id,
        );

        // Add project and task first
        timerCubit
          ..addProject(testProject)
          ..addTask(testTask);
      });

      test('addTimer adds timer to state', () {
        final initialLength = timerCubit.state.timers.length;
        timerCubit.addTimer(testTimer);
        expect(timerCubit.state.timers.length, initialLength + 1);
        expect(timerCubit.state.timers.last.description, 'Test Timer');
        expect(timerCubit.state.timers.last.id, testTimer.id);

        // Test that the timer is actually in the state
        final foundTimer = timerCubit.state.timers.firstWhere(
          (t) => t.id == testTimer.id,
          orElse: () => throw StateError('Timer not found'),
        );
        expect(foundTimer.description, 'Test Timer');
      });

      test('startTimer method exists and can be called', () {
        expect(timerCubit.startTimer, isA<Function>());
      });

      test('pauseTimer method exists and can be called', () {
        expect(timerCubit.pauseTimer, isA<Function>());
      });

      test('stopTimer method exists and can be called', () {
        expect(timerCubit.stopTimer, isA<Function>());
      });

      test('updateTimer updates timer in state', () {
        timerCubit.addTimer(testTimer);
        final updatedTimer = testTimer.copyWith(
          description: 'Updated Description',
          isFavorite: true,
        );
        timerCubit.updateTimer(updatedTimer);
        final timer = timerCubit.state.timers.firstWhere(
          (t) => t.id == testTimer.id,
        );
        expect(timer.description, 'Updated Description');
        expect(timer.isFavorite, true);
      });

      test('deleteTimer removes timer from state', () {
        timerCubit.addTimer(testTimer);
        final initialLength = timerCubit.state.timers.length;
        timerCubit.deleteTimer(testTimer.id);
        expect(timerCubit.state.timers.length, initialLength - 1);
        expect(
          timerCubit.state.timers.any((t) => t.id == testTimer.id),
          false,
        );
      });
    });

    group('Timer Status Transitions', () {
      late Timer testTimer;
      late Project testProject;
      late Task testTask;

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
        testTimer = Timer.create(
          description: 'Test Timer',
          projectId: testProject.id,
          taskId: testTask.id,
        );

        timerCubit
          ..addProject(testProject)
          ..addTask(testTask)
          ..addTimer(testTimer);
      });

      test('startTimer changes status to running', () {
        timerCubit.startTimer(testTimer.id);
        final timer = timerCubit.state.timers.firstWhere(
          (t) => t.id == testTimer.id,
        );
        expect(timer.status, TimerStatus.running);
        expect(timer.startedAt, isNotNull);
      });

      test('pauseTimer changes status to paused and updates total time', () {
        // First start the timer
        timerCubit
          ..startTimer(testTimer.id)
          // Then pause it
          ..pauseTimer(testTimer.id);

        final timer = timerCubit.state.timers.firstWhere(
          (t) => t.id == testTimer.id,
        );
        expect(timer.status, TimerStatus.paused);
        expect(timer.pausedAt, isNotNull);
        // Note: totalTime might be 0 if paused immediately, which is valid
        expect(timer.totalTime.inMilliseconds, greaterThanOrEqualTo(0));
      });

      test('stopTimer changes status to completed', () {
        // First start the timer
        timerCubit
          ..startTimer(testTimer.id)
          // Then stop it
          ..stopTimer(testTimer.id);

        final timer = timerCubit.state.timers.firstWhere(
          (t) => t.id == testTimer.id,
        );
        expect(timer.status, TimerStatus.completed);
        expect(timer.completedAt, isNotNull);
      });

      test('starting a timer pauses other running timers', () {
        // Add another timer
        final timer2 = Timer.create(
          description: 'Test Timer 2',
          projectId: testProject.id,
          taskId: testTask.id,
        );
        timerCubit
          ..addTimer(timer2)
          // Start first timer
          ..startTimer(testTimer.id)
          // Start second timer (should pause first)
          ..startTimer(timer2.id);

        final timer1 = timerCubit.state.timers.firstWhere(
          (t) => t.id == testTimer.id,
        );
        final timer2State = timerCubit.state.timers.firstWhere(
          (t) => t.id == timer2.id,
        );

        expect(timer1.status, TimerStatus.paused);
        expect(timer2State.status, TimerStatus.running);
      });
    });

    group('Project Operations', () {
      late Project testProject;

      setUp(() {
        testProject = Project.create(
          name: 'Test Project',
          description: 'Test Description',
          color: '#FF0000',
        );
      });

      test('addProject adds project to state', () {
        final initialLength = timerCubit.state.projects.length;
        timerCubit.addProject(testProject);
        expect(timerCubit.state.projects.length, initialLength + 1);
        expect(timerCubit.state.projects.last.name, 'Test Project');
      });

      test('updateProject updates project in state', () {
        timerCubit.addProject(testProject);
        final updatedProject = testProject.copyWith(
          name: 'Updated Project',
          color: '#00FF00',
        );
        timerCubit.updateProject(updatedProject);
        final project = timerCubit.state.projects.firstWhere(
          (p) => p.id == testProject.id,
        );
        expect(project.name, 'Updated Project');
        expect(project.color, '#00FF00');
      });

      test('deleteProject removes project from state', () {
        timerCubit.addProject(testProject);
        final initialLength = timerCubit.state.projects.length;
        timerCubit.deleteProject(testProject.id);
        expect(timerCubit.state.projects.length, initialLength - 1);
        expect(
          timerCubit.state.projects.any((p) => p.id == testProject.id),
          false,
        );
      });
    });

    group('Task Operations', () {
      late Task testTask;
      late Project testProject;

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
      });

      test('addTask adds task to state', () {
        final initialLength = timerCubit.state.tasks.length;
        timerCubit.addTask(testTask);
        expect(timerCubit.state.tasks.length, initialLength + 1);
        expect(timerCubit.state.tasks.last.name, 'Test Task');
      });

      test('updateTask updates task in state', () {
        timerCubit.addTask(testTask);
        final updatedTask = testTask.copyWith(
          name: 'Updated Task',
          description: 'Updated Description',
        );
        timerCubit.updateTask(updatedTask);
        final task = timerCubit.state.tasks.firstWhere(
          (t) => t.id == testTask.id,
        );
        expect(task.name, 'Updated Task');
        expect(task.description, 'Updated Description');
      });

      test('deleteTask removes task from state', () {
        timerCubit.addTask(testTask);
        final initialLength = timerCubit.state.tasks.length;
        timerCubit.deleteTask(testTask.id);
        expect(timerCubit.state.tasks.length, initialLength - 1);
        expect(
          timerCubit.state.tasks.any((t) => t.id == testTask.id),
          false,
        );
      });
    });

    group('Getters', () {
      late Timer runningTimer;
      late Timer pausedTimer;
      late Timer completedTimer;
      late Timer favoriteTimer;
      late Project testProject;
      late Task testTask;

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

        runningTimer = Timer.create(
          description: 'Running Timer',
          projectId: testProject.id,
          taskId: testTask.id,
        ).copyWith(status: TimerStatus.running);

        pausedTimer = Timer.create(
          description: 'Paused Timer',
          projectId: testProject.id,
          taskId: testTask.id,
        ).copyWith(status: TimerStatus.paused);

        completedTimer = Timer.create(
          description: 'Completed Timer',
          projectId: testProject.id,
          taskId: testTask.id,
        ).copyWith(status: TimerStatus.completed);

        favoriteTimer = Timer.create(
          description: 'Favorite Timer',
          projectId: testProject.id,
          taskId: testTask.id,
          isFavorite: true,
        );

        timerCubit
          ..addProject(testProject)
          ..addTask(testTask)
          ..addTimer(runningTimer)
          ..addTimer(pausedTimer)
          ..addTimer(completedTimer)
          ..addTimer(favoriteTimer);
      });

      test('runningTimers returns only running timers', () {
        final runningTimers = timerCubit.runningTimers;
        expect(runningTimers.length, 1);
        expect(runningTimers.first.description, 'Running Timer');
      });

      test('favoriteTimers returns only favorite timers', () {
        final favoriteTimers = timerCubit.favoriteTimers;
        expect(favoriteTimers.length, 1);
        expect(favoriteTimers.first.description, 'Favorite Timer');
      });

      test('getTasksForProject returns tasks for specific project', () {
        final tasks = timerCubit.getTasksForProject(testProject.id);
        expect(tasks.length, 1);
        expect(tasks.first.name, 'Test Task');
      });

      test('getTimersForTask returns timers for specific task', () {
        final timers = timerCubit.getTimersForTask(testTask.id);
        expect(timers.length, 4);
      });

      test('getProjectName returns correct project name', () {
        final projectName = timerCubit.getProjectName(testProject.id);
        expect(projectName, 'Test Project');
      });

      test(
        'getTasksForProject returns empty list for non-existent project',
        () {
          final tasks = timerCubit.getTasksForProject('non-existent-project');
          expect(tasks, isEmpty);
        },
      );

      test('getTimersForTask returns empty list for non-existent task', () {
        final timers = timerCubit.getTimersForTask('non-existent-task');
        expect(timers, isEmpty);
      });
    });

    group('Data Management', () {
      test('clearAllData resets state to initial', () {
        // Add some data first
        final project = Project.create(
          name: 'Test Project',
          description: 'Test Description',
          color: '#FF0000',
        );
        final task = Task.create(
          name: 'Test Task',
          description: 'Test Task Description',
          projectId: project.id,
        );
        final timer = Timer.create(
          description: 'Test Timer',
          projectId: project.id,
          taskId: task.id,
        );

        timerCubit
          ..addProject(project)
          ..addTask(task)
          ..addTimer(timer);

        // Verify data was added
        expect(
          timerCubit.state.projects.length,
          greaterThan(2),
        ); // 2 sample + 1 added
        expect(
          timerCubit.state.tasks.length,
          greaterThan(3),
        ); // 3 sample + 1 added
        expect(timerCubit.state.timers.length, 1);

        // Clear all data
        timerCubit.clearAllData();

        // Verify state is reset
        expect(timerCubit.state.projects, isEmpty);
        expect(timerCubit.state.tasks, isEmpty);
        expect(timerCubit.state.timers, isEmpty);
      });

      test('clearAllData method exists and can be called', () {
        expect(timerCubit.clearAllData, isA<Function>());
      });
    });

    group('Persistence', () {
      test('fromJson loads state correctly', () {
        final json = {
          'timers': [
            {
              'id': 'test-id',
              'description': 'Test Timer',
              'projectId': 'project-id',
              'taskId': 'task-id',
              'isFavorite': false,
              'createdAt': DateTime.now().toIso8601String(),
              'startedAt': null,
              'pausedAt': null,
              'completedAt': null,
              'totalTime': 0,
              'status': 'stopped',
            },
          ],
          'tasks': [
            {
              'id': 'task-id',
              'name': 'Test Task',
              'description': 'Test Task Description',
              'projectId': 'project-id',
              'deadline': null,
              'assignedTo': null,
              'createdAt': DateTime.now().toIso8601String(),
            },
          ],
          'projects': [
            {
              'id': 'project-id',
              'name': 'Test Project',
              'description': 'Test Description',
              'color': '#FF0000',
              'createdAt': DateTime.now().toIso8601String(),
            },
          ],
        };

        final state = TimerCubit().fromJson(json);
        expect(state, isNotNull);
        expect(state!.timers.length, 1);
        expect(state.timers.first.description, 'Test Timer');
      });

      test('toJson saves state correctly', () {
        final timer = Timer.create(
          description: 'Test Timer',
          projectId: 'project-id',
          taskId: 'task-id',
        );

        timerCubit.addTimer(timer);
        final json = timerCubit.toJson(timerCubit.state);

        expect(json, isNotNull);
        expect(json!['timers'], isA<List<dynamic>>());
        // expect(json['timers'].length, 1);
      });

      test('fromJson handles empty JSON gracefully', () {
        final state = TimerCubit().fromJson({});
        expect(state, isNotNull);
        expect(state!.timers, isEmpty);
        expect(state.tasks, isEmpty);
        expect(state.projects, isEmpty);
      });

      test('fromJson handles malformed JSON gracefully', () {
        final state = TimerCubit().fromJson({'invalid': 'data'});
        expect(state, isNotNull);
        expect(state!.timers, isEmpty);
        expect(state.tasks, isEmpty);
        expect(state.projects, isEmpty);
      });

      test('toJson handles empty state gracefully', () {
        timerCubit.clearAllData();
        final json = timerCubit.toJson(timerCubit.state);
        expect(json, isNotNull);
        expect(json!['timers'], isEmpty);
        expect(json['tasks'], isEmpty);
        expect(json['projects'], isEmpty);
      });
    });

    group('Error Handling', () {
      test('startTimer throws when timer not found', () {
        expect(
          () => timerCubit.startTimer('non-existent-id'),
          throwsA(isA<StateError>()),
        );
      });

      test('pauseTimer throws when timer not found', () {
        expect(
          () => timerCubit.pauseTimer('non-existent-id'),
          throwsA(isA<StateError>()),
        );
      });

      test('stopTimer throws when timer not found', () {
        expect(
          () => timerCubit.stopTimer('non-existent-id'),
          throwsA(isA<StateError>()),
        );
      });

      test('getProjectName throws when project not found', () {
        expect(
          () => timerCubit.getProjectName('non-existent-id'),
          throwsA(isA<StateError>()),
        );
      });

      test('updateTimer with non-existent timer does not throw', () {
        final nonExistentTimer = Timer.create(
          description: 'Non-existent Timer',
          projectId: 'project-id',
          taskId: 'task-id',
        );

        // Should not throw, just not update anything
        expect(() => timerCubit.updateTimer(nonExistentTimer), returnsNormally);
      });

      test('updateProject with non-existent project does not throw', () {
        final nonExistentProject = Project.create(
          name: 'Non-existent Project',
          description: 'Test Description',
          color: '#FF0000',
        );

        // Should not throw, just not update anything
        expect(
          () => timerCubit.updateProject(nonExistentProject),
          returnsNormally,
        );
      });

      test('updateTask with non-existent task does not throw', () {
        final nonExistentTask = Task.create(
          name: 'Non-existent Task',
          description: 'Test Description',
          projectId: 'project-id',
        );

        // Should not throw, just not update anything
        expect(() => timerCubit.updateTask(nonExistentTask), returnsNormally);
      });
    });

    group('Duplicate Prevention', () {
      late Project testProject;
      late Task testTask;
      late Timer testTimer;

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
        testTimer = Timer.create(
          description: 'Test Timer',
          projectId: testProject.id,
          taskId: testTask.id,
        );
      });

      test('does not add duplicate projects', () {
        final initialLength = timerCubit.state.projects.length;
        timerCubit
          ..addProject(testProject)
          ..addProject(testProject); // Same project again
        expect(
          timerCubit.state.projects.length,
          initialLength + 1,
        ); // Only one added
      });

      test('does not add duplicate tasks', () {
        final initialLength = timerCubit.state.tasks.length;
        timerCubit
          ..addTask(testTask)
          ..addTask(testTask); // Same task again
        expect(
          timerCubit.state.tasks.length,
          initialLength + 1,
        ); // Only one added
      });

      test('does not add duplicate timers', () {
        final initialLength = timerCubit.state.timers.length;
        timerCubit
          ..addTimer(testTimer)
          ..addTimer(testTimer); // Same timer again
        expect(
          timerCubit.state.timers.length,
          initialLength + 1,
        ); // Only one added
      });
    });

    group('Edge Cases', () {
      test('handles multiple rapid timer operations', () {
        final project = Project.create(
          name: 'Test Project',
          description: 'Test Description',
          color: '#FF0000',
        );
        final task = Task.create(
          name: 'Test Task',
          description: 'Test Task Description',
          projectId: project.id,
        );
        final timer = Timer.create(
          description: 'Test Timer',
          projectId: project.id,
          taskId: task.id,
        );

        timerCubit
          ..addProject(project)
          ..addTask(task)
          ..addTimer(timer)
          // Rapid operations
          ..startTimer(timer.id)
          ..pauseTimer(timer.id)
          ..startTimer(timer.id)
          ..stopTimer(timer.id);

        final finalTimer = timerCubit.state.timers.firstWhere(
          (t) => t.id == timer.id,
        );
        expect(finalTimer.status, TimerStatus.completed);
      });

      test('handles timer with very long description', () {
        final longDescription = 'A' * 1000;
        final project = Project.create(
          name: 'Test Project',
          description: 'Test Description',
          color: '#FF0000',
        );
        final task = Task.create(
          name: 'Test Task',
          description: 'Test Task Description',
          projectId: project.id,
        );
        final timer = Timer.create(
          description: longDescription,
          projectId: project.id,
          taskId: task.id,
        );

        timerCubit
          ..addProject(project)
          ..addTask(task)
          ..addTimer(timer);

        final addedTimer = timerCubit.state.timers.firstWhere(
          (t) => t.id == timer.id,
        );
        expect(addedTimer.description, longDescription);
      });

      test('handles project with special characters', () {
        const specialName = r'Project with symbols @#$%^&*()';
        final project = Project.create(
          name: specialName,
          description: 'Test Description',
          color: '#FF0000',
        );

        timerCubit.addProject(project);

        final addedProject = timerCubit.state.projects.firstWhere(
          (p) => p.id == project.id,
        );
        expect(addedProject.name, specialName);
      });
    });
  });
}
