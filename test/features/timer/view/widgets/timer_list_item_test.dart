import 'package:fleek/features/timer/models/models.dart';
import 'package:fleek/features/timer/view/widgets/timer_list_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('TimerListItem', () {
    late Timer testTimer;
    late Task testTask;
    late Project testProject;

    setUp(() {
      testProject = Project(
        id: 'project-1',
        name: 'Test Project',
        color: '#FF0000',
        createdAt: DateTime.now(),
      );

      testTask = Task(
        id: 'task-1',
        name: 'Test Task',
        projectId: testProject.id,
        createdAt: DateTime.now(),
        deadline: DateTime.now().add(const Duration(days: 7)),
      );

      testTimer = Timer.create(
        taskId: testTask.id,
        projectId: testProject.id,
        description: 'Test Description',
      );
    });

    test('TimerListItem can be instantiated', () {
      expect(
        () => TimerListItem(timer: testTimer),
        returnsNormally,
      );
    });

    test('TimerListItem has correct type', () {
      final widget = TimerListItem(timer: testTimer);
      expect(widget, isA<StatelessWidget>());
    });

    test('TimerListItem timer property is accessible', () {
      final widget = TimerListItem(timer: testTimer);
      expect(widget.timer, testTimer);
    });

    test('TimerListItem can be instantiated with different timer statuses', () {
      final runningTimer = Timer(
        id: 'timer-1',
        description: 'Running Timer',
        projectId: testProject.id,
        taskId: testTask.id,
        createdAt: DateTime.now(),
        status: TimerStatus.running,
      );

      final pausedTimer = Timer(
        id: 'timer-2',
        description: 'Paused Timer',
        projectId: testProject.id,
        taskId: testTask.id,
        createdAt: DateTime.now(),
        status: TimerStatus.paused,
      );

      final completedTimer = Timer(
        id: 'timer-3',
        description: 'Completed Timer',
        projectId: testProject.id,
        taskId: testTask.id,
        createdAt: DateTime.now(),
        status: TimerStatus.completed,
      );

      expect(() => TimerListItem(timer: runningTimer), returnsNormally);
      expect(() => TimerListItem(timer: pausedTimer), returnsNormally);
      expect(() => TimerListItem(timer: completedTimer), returnsNormally);
    });

    test('TimerListItem can be instantiated without TimerCubit dependency', () {
      expect(() => TimerListItem(timer: testTimer), returnsNormally);
    });

    test('TimerListItem handles timer with favorite status', () {
      final favoriteTimer = Timer(
        id: 'timer-4',
        description: 'Favorite Timer',
        projectId: testProject.id,
        taskId: testTask.id,
        createdAt: DateTime.now(),
        isFavorite: true,
      );

      expect(() => TimerListItem(timer: favoriteTimer), returnsNormally);
    });

    test('TimerListItem handles timer with long description', () {
      final longDescriptionTimer = Timer(
        id: 'timer-5',
        description: 'A very long description that might cause layout issues',
        projectId: testProject.id,
        taskId: testTask.id,
        createdAt: DateTime.now(),
      );

      expect(() => TimerListItem(timer: longDescriptionTimer), returnsNormally);
    });

    test('TimerListItem handles timer with zero duration', () {
      final zeroDurationTimer = Timer(
        id: 'timer-6',
        description: 'Zero Duration Timer',
        projectId: testProject.id,
        taskId: testTask.id,
        createdAt: DateTime.now(),
      );

      expect(() => TimerListItem(timer: zeroDurationTimer), returnsNormally);
    });

    test('TimerListItem handles timer with very long duration', () {
      final longDurationTimer = Timer(
        id: 'timer-7',
        description: 'Long Duration Timer',
        projectId: testProject.id,
        taskId: testTask.id,
        createdAt: DateTime.now(),
        totalTime: const Duration(hours: 999, minutes: 59, seconds: 59),
      );

      expect(() => TimerListItem(timer: longDurationTimer), returnsNormally);
    });

    test('TimerListItem handles timer with started and paused times', () {
      final timerWithTimes = Timer(
        id: 'timer-8',
        description: 'Timer with times',
        projectId: testProject.id,
        taskId: testTask.id,
        createdAt: DateTime.now(),
        startedAt: DateTime.now().subtract(const Duration(hours: 1)),
        pausedAt: DateTime.now().subtract(const Duration(minutes: 30)),
      );

      expect(() => TimerListItem(timer: timerWithTimes), returnsNormally);
    });

    test('TimerListItem handles timer with completed time', () {
      final completedTimer = Timer(
        id: 'timer-9',
        description: 'Completed Timer',
        projectId: testProject.id,
        taskId: testTask.id,
        createdAt: DateTime.now(),
        completedAt: DateTime.now(),
        status: TimerStatus.completed,
      );

      expect(() => TimerListItem(timer: completedTimer), returnsNormally);
    });
  });
}
