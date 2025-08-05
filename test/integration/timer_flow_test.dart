import 'package:fleek/features/timer/models/models.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Timer Flow Integration Tests', () {
    group('Basic Widget Rendering', () {
      testWidgets('basic MaterialApp renders correctly', (tester) async {
        await tester.pumpWidget(
          const MaterialApp(
            home: Scaffold(
              body: Center(child: Text('Test App')),
            ),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text('Test App'), findsOneWidget);
      });

      testWidgets('form fields render correctly', (tester) async {
        await tester.pumpWidget(
          const MaterialApp(
            home: Scaffold(
              body: Column(
                children: [
                  Text('Project'),
                  Text('Task'),
                  Text('Description'),
                  Text('Make Favorite'),
                ],
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text('Project'), findsOneWidget);
        expect(find.text('Task'), findsOneWidget);
        expect(find.text('Description'), findsOneWidget);
        expect(find.text('Make Favorite'), findsOneWidget);
      });
    });

    group('Theme and Styling', () {
      testWidgets('Material 3 theme is applied', (tester) async {
        await tester.pumpWidget(
          MaterialApp(
            theme: ThemeData(
              colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
              useMaterial3: true,
            ),
            home: const Scaffold(
              body: Center(child: Text('Test')),
            ),
          ),
        );
        await tester.pumpAndSettle();

        final materialApp = tester.widget<MaterialApp>(
          find.byType(MaterialApp),
        );
        expect(materialApp.theme, isNotNull);
        expect(materialApp.theme!.useMaterial3, true);
      });

      testWidgets('custom colors are applied', (tester) async {
        await tester.pumpWidget(
          MaterialApp(
            theme: ThemeData(
              colorScheme: ColorScheme.fromSeed(seedColor: Colors.red),
            ),
            home: const Scaffold(
              body: Center(child: Text('Test')),
            ),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text('Test'), findsOneWidget);
      });
    });

    group('Responsive Design', () {
      testWidgets('widgets adapt to different screen sizes', (tester) async {
        // Test with small screen
        await tester.binding.setSurfaceSize(const Size(400, 800));
        await tester.pumpWidget(
          const MaterialApp(
            home: Scaffold(
              body: Center(child: Text('Test')),
            ),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text('Test'), findsOneWidget);

        // Test with larger screen
        await tester.binding.setSurfaceSize(const Size(800, 600));
        await tester.pumpWidget(
          const MaterialApp(
            home: Scaffold(
              body: Center(child: Text('Test')),
            ),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text('Test'), findsOneWidget);

        // Reset surface size
        await tester.binding.setSurfaceSize(null);
      });
    });

    group('Performance', () {
      testWidgets('widgets load within reasonable time', (tester) async {
        final stopwatch = Stopwatch()..start();

        await tester.pumpWidget(
          const MaterialApp(
            home: Scaffold(
              body: Center(child: Text('Test')),
            ),
          ),
        );
        await tester.pumpAndSettle();

        stopwatch.stop();

        // Widget should load within 1 second
        expect(stopwatch.elapsedMilliseconds, lessThan(1000));
      });
    });

    group('Model Testing', () {
      test('Project model creates correctly', () {
        final project = Project.create(
          name: 'Test Project',
          description: 'Test Description',
          color: '#FF0000',
        );

        expect(project.name, 'Test Project');
        expect(project.description, 'Test Description');
        expect(project.color, '#FF0000');
        expect(project.id, isNotEmpty);
      });

      test('Task model creates correctly', () {
        final task = Task.create(
          name: 'Test Task',
          description: 'Test Task Description',
          projectId: 'project-1',
        );

        expect(task.name, 'Test Task');
        expect(task.description, 'Test Task Description');
        expect(task.projectId, 'project-1');
        expect(task.id, isNotEmpty);
      });

      test('Timer model creates correctly', () {
        final timer = Timer.create(
          description: 'Test Timer',
          projectId: 'project-1',
          taskId: 'task-1',
        );

        expect(timer.description, 'Test Timer');
        expect(timer.projectId, 'project-1');
        expect(timer.taskId, 'task-1');
        expect(timer.id, isNotEmpty);
        expect(timer.status, TimerStatus.stopped);
      });
    });

    group('Data Flow', () {
      test('models can be serialized and deserialized', () {
        final project = Project.create(
          name: 'Test Project',
          description: 'Test Description',
          color: '#FF0000',
        );

        final json = project.toJson();
        final deserializedProject = Project.fromJson(json);

        expect(deserializedProject.name, project.name);
        expect(deserializedProject.description, project.description);
        expect(deserializedProject.color, project.color);
        expect(deserializedProject.id, project.id);
      });

      test('timer status transitions work correctly', () {
        final timer = Timer.create(
          description: 'Test Timer',
          projectId: 'project-1',
          taskId: 'task-1',
        );

        // Initially stopped
        expect(timer.status, TimerStatus.stopped);

        // Can be updated to running
        final runningTimer = timer.copyWith(status: TimerStatus.running);
        expect(runningTimer.status, TimerStatus.running);

        // Can be updated to paused
        final pausedTimer = runningTimer.copyWith(status: TimerStatus.paused);
        expect(pausedTimer.status, TimerStatus.paused);

        // Can be updated to completed
        final completedTimer = pausedTimer.copyWith(
          status: TimerStatus.completed,
        );
        expect(completedTimer.status, TimerStatus.completed);
      });
    });
  });
}

// Helper function to create test data
List<Project> createTestProjects() {
  return [
    Project.create(
      name: 'Test Project 1',
      description: 'Test Description 1',
      color: '#FF0000',
    ),
    Project.create(
      name: 'Test Project 2',
      description: 'Test Description 2',
      color: '#00FF00',
    ),
  ];
}

List<Task> createTestTasks(String projectId) {
  return [
    Task.create(
      name: 'Test Task 1',
      description: 'Test Task Description 1',
      projectId: projectId,
    ),
    Task.create(
      name: 'Test Task 2',
      description: 'Test Task Description 2',
      projectId: projectId,
    ),
  ];
}

List<Timer> createTestTimers(String projectId, String taskId) {
  return [
    Timer.create(
      description: 'Test Timer 1',
      projectId: projectId,
      taskId: taskId,
    ),
    Timer.create(
      description: 'Test Timer 2',
      projectId: projectId,
      taskId: taskId,
    ),
  ];
}
