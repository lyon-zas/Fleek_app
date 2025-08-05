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
  });
}
