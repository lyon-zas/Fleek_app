import 'package:fleek/features/timer/models/timer.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Timer', () {
    group('Creation', () {
      test('creates timer with required fields', () {
        final timer = Timer.create(
          description: 'Test Timer',
          projectId: 'project-1',
          taskId: 'task-1',
        );

        expect(timer.description, 'Test Timer');
        expect(timer.projectId, 'project-1');
        expect(timer.taskId, 'task-1');
        expect(timer.id, isNotEmpty);
        expect(timer.createdAt, isA<DateTime>());
        expect(timer.status, TimerStatus.stopped);
        expect(timer.isFavorite, false);
      });

      test('creates timer with optional fields', () {
        final timer = Timer.create(
          description: 'Test Timer',
          projectId: 'project-1',
          taskId: 'task-1',
          isFavorite: true,
        );

        expect(timer.isFavorite, true);
      });

      test('generates unique IDs for different timers', () {
        final timer1 = Timer.create(
          description: 'Timer 1',
          projectId: 'project-1',
          taskId: 'task-1',
        );

        final timer2 = Timer.create(
          description: 'Timer 2',
          projectId: 'project-1',
          taskId: 'task-1',
        );

        expect(timer1.id, isNot(equals(timer2.id)));
      });
    });

    group('Status Management', () {
      test('starts with stopped status', () {
        final timer = Timer.create(
          description: 'Test Timer',
          projectId: 'project-1',
          taskId: 'task-1',
        );

        expect(timer.status, TimerStatus.stopped);
      });

      test('can be updated to running status', () {
        final timer = Timer.create(
          description: 'Test Timer',
          projectId: 'project-1',
          taskId: 'task-1',
        );

        final runningTimer = timer.copyWith(
          status: TimerStatus.running,
          startedAt: DateTime.now(),
        );

        expect(runningTimer.status, TimerStatus.running);
        expect(runningTimer.startedAt, isNotNull);
      });

      test('can be updated to paused status', () {
        final timer = Timer.create(
          description: 'Test Timer',
          projectId: 'project-1',
          taskId: 'task-1',
        );

        final pausedTimer = timer.copyWith(
          status: TimerStatus.paused,
          pausedAt: DateTime.now(),
        );

        expect(pausedTimer.status, TimerStatus.paused);
        expect(pausedTimer.pausedAt, isNotNull);
      });

      test('can be updated to completed status', () {
        final timer = Timer.create(
          description: 'Test Timer',
          projectId: 'project-1',
          taskId: 'task-1',
        );

        final completedTimer = timer.copyWith(
          status: TimerStatus.completed,
          completedAt: DateTime.now(),
        );

        expect(completedTimer.status, TimerStatus.completed);
        expect(completedTimer.completedAt, isNotNull);
      });
    });

    group('Serialization', () {
      test('converts to JSON correctly', () {
        final now = DateTime.now();
        final timer = Timer(
          id: 'test-id',
          description: 'Test Timer',
          projectId: 'project-1',
          taskId: 'task-1',
          isFavorite: true,
          createdAt: now,
          startedAt: now.add(const Duration(minutes: 5)),
          pausedAt: now.add(const Duration(minutes: 10)),
          completedAt: now.add(const Duration(minutes: 15)),
          totalTime: const Duration(hours: 1, minutes: 30),
          status: TimerStatus.completed,
        );

        final json = timer.toJson();

        expect(json['id'], 'test-id');
        expect(json['description'], 'Test Timer');
        expect(json['projectId'], 'project-1');
        expect(json['taskId'], 'task-1');
        expect(json['isFavorite'], true);
        expect(json['createdAt'], now.toIso8601String());
        expect(
          json['startedAt'],
          now.add(const Duration(minutes: 5)).toIso8601String(),
        );
        expect(
          json['pausedAt'],
          now.add(const Duration(minutes: 10)).toIso8601String(),
        );
        expect(
          json['completedAt'],
          now.add(const Duration(minutes: 15)).toIso8601String(),
        );
        expect(json['totalTime'], 5400); // 1 hour 30 minutes in seconds
        expect(json['status'], 'completed');
      });

      test('creates from JSON correctly', () {
        final now = DateTime.now();
        final json = {
          'id': 'test-id',
          'description': 'Test Timer',
          'projectId': 'project-1',
          'taskId': 'task-1',
          'isFavorite': true,
          'createdAt': now.toIso8601String(),
          'startedAt': now.add(const Duration(minutes: 5)).toIso8601String(),
          'pausedAt': now.add(const Duration(minutes: 10)).toIso8601String(),
          'completedAt': now.add(const Duration(minutes: 15)).toIso8601String(),
          'totalTime': 5400,
          'status': 'completed',
        };

        final timer = Timer.fromJson(json);

        expect(timer.id, 'test-id');
        expect(timer.description, 'Test Timer');
        expect(timer.projectId, 'project-1');
        expect(timer.taskId, 'task-1');
        expect(timer.isFavorite, true);
        expect(timer.createdAt, now);
        expect(timer.startedAt, now.add(const Duration(minutes: 5)));
        expect(timer.pausedAt, now.add(const Duration(minutes: 10)));
        expect(timer.completedAt, now.add(const Duration(minutes: 15)));
        expect(timer.totalTime, const Duration(hours: 1, minutes: 30));
        expect(timer.status, TimerStatus.completed);
      });

      test('handles null values in JSON', () {
        final now = DateTime.now();
        final json = {
          'id': 'test-id',
          'description': 'Test Timer',
          'projectId': 'project-1',
          'taskId': 'task-1',
          'isFavorite': false,
          'createdAt': now.toIso8601String(),
          'startedAt': null,
          'pausedAt': null,
          'completedAt': null,
          'totalTime': 0,
          'status': 'stopped',
        };

        final timer = Timer.fromJson(json);

        expect(timer.startedAt, null);
        expect(timer.pausedAt, null);
        expect(timer.completedAt, null);
        expect(timer.totalTime, Duration.zero);
      });
    });

    group('Copy With', () {
      test('creates copy with updated values', () {
        final original = Timer.create(
          description: 'Original Timer',
          projectId: 'project-1',
          taskId: 'task-1',
        );

        final updated = original.copyWith(
          description: 'Updated Timer',
          isFavorite: true,
          status: TimerStatus.running,
        );

        expect(updated.description, 'Updated Timer');
        expect(updated.isFavorite, true);
        expect(updated.status, TimerStatus.running);
        expect(updated.id, original.id);
        expect(updated.projectId, original.projectId);
        expect(updated.taskId, original.taskId);
      });

      test('preserves original values when not specified', () {
        final original = Timer.create(
          description: 'Original Timer',
          projectId: 'project-1',
          taskId: 'task-1',
          isFavorite: true,
        );

        final updated = original.copyWith(description: 'Updated Timer');

        expect(updated.description, 'Updated Timer');
        expect(updated.isFavorite, original.isFavorite);
        expect(updated.status, original.status);
        expect(updated.id, original.id);
        expect(updated.projectId, original.projectId);
        expect(updated.taskId, original.taskId);
      });
    });

    group('Equality', () {
      test('timers with same values are equal', () {
        final now = DateTime.now();
        final timer1 = Timer(
          id: 'test-id',
          description: 'Test Timer',
          projectId: 'project-1',
          taskId: 'task-1',
          createdAt: now,
        );

        final timer2 = Timer(
          id: 'test-id',
          description: 'Test Timer',
          projectId: 'project-1',
          taskId: 'task-1',
          createdAt: now,
        );

        expect(timer1, equals(timer2));
      });

      test('timers with different values are not equal', () {
        final timer1 = Timer.create(
          description: 'Timer 1',
          projectId: 'project-1',
          taskId: 'task-1',
        );

        final timer2 = Timer.create(
          description: 'Timer 2',
          projectId: 'project-1',
          taskId: 'task-1',
        );

        expect(timer1, isNot(equals(timer2)));
      });
    });

    group('Duration Calculation', () {
      test('calculates total time correctly', () {
        final now = DateTime.now();
        final timer = Timer(
          id: 'test-id',
          description: 'Test Timer',
          projectId: 'project-1',
          taskId: 'task-1',
          createdAt: now,
          startedAt: now,
          pausedAt: now.add(const Duration(hours: 1)),
          completedAt: now.add(const Duration(hours: 2)),
          totalTime: const Duration(hours: 2),
          status: TimerStatus.completed,
        );

        expect(timer.totalTime, const Duration(hours: 2));
      });

      test('handles zero duration', () {
        final timer = Timer.create(
          description: 'Test Timer',
          projectId: 'project-1',
          taskId: 'task-1',
        );

        expect(timer.totalTime, Duration.zero);
      });
    });

    group('Edge Cases', () {
      test('handles empty description', () {
        final timer = Timer.create(
          description: '',
          projectId: 'project-1',
          taskId: 'task-1',
        );

        expect(timer.description, '');
      });

      test('handles very long description', () {
        final longDescription = 'A' * 1000;
        final timer = Timer.create(
          description: longDescription,
          projectId: 'project-1',
          taskId: 'task-1',
        );

        expect(timer.description, longDescription);
      });

      test('handles special characters in description', () {
        const specialDescription = r'Test Timer with emojis and symbols #$%';
        final timer = Timer.create(
          description: specialDescription,
          projectId: 'project-1',
          taskId: 'task-1',
        );

        expect(timer.description, specialDescription);
      });

      test('handles future dates', () {
        final futureDate = DateTime.now().add(const Duration(days: 1));
        final timer = Timer.create(
          description: 'Test Timer',
          projectId: 'project-1',
          taskId: 'task-1',
        );

        final futureTimer = timer.copyWith(completedAt: futureDate);
        expect(futureTimer.completedAt, futureDate);
      });
    });
  });
}
