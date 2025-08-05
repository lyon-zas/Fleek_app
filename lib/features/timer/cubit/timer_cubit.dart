import 'dart:async' as async;

import 'package:equatable/equatable.dart';
import 'package:fleek/features/timer/models/models.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';

part 'timer_state.dart';

class TimerCubit extends HydratedCubit<TimerState> {
  TimerCubit() : super(const TimerState()) {
    // Initialize sample data once when cubit is created
    _initializeSampleData();
  }

  @override
  TimerState? fromJson(Map<String, dynamic> json) {
    try {
      return TimerState.fromJson(json);
    } on Exception catch (_) {
      return const TimerState();
    }
  }

  @override
  Map<String, dynamic>? toJson(TimerState state) {
    try {
      return state.toJson();
    } on Exception catch (_) {
      return null;
    }
  }

  async.Timer? _timerTicker;

  void _initializeSampleData() {
    // Add sample projects
    final project1 = Project.create(
      name: 'SO056 - Booqio V2',
      description: 'Booqio V2 mobile application',
      color: '#FFC629',
    );
    final project2 = Project.create(
      name: 'Website Redesign',
      description: 'Company website redesign project',
      color: '#2196F3',
    );

    addProject(project1);
    addProject(project2);

    // Add sample tasks
    final task1 = Task.create(
      name: 'iOS app deployment',
      description: 'Deploy iOS app to App Store',
      projectId: project1.id,
      deadline: DateTime.now().add(const Duration(days: 7)),
      assignedTo: 'John Doe',
    );
    final task2 = Task.create(
      name: 'API Integration',
      description: 'Integrate REST API endpoints',
      projectId: project1.id,
      deadline: DateTime.now().add(const Duration(days: 14)),
      assignedTo: 'Jane Smith',
    );
    final task3 = Task.create(
      name: 'Homepage Design',
      description: 'Design new homepage layout',
      projectId: project2.id,
      deadline: DateTime.now().add(const Duration(days: 10)),
      assignedTo: 'Mike Johnson',
    );

    addTask(task1);
    addTask(task2);
    addTask(task3);

    // Add sample timers
    // final timer1 = Timer.create(
    //   description: 'Working on iOS deployment',
    //   projectId: project1.id,
    //   taskId: task1.id,
    //   isFavorite: true,
    // );
    // final timer2 = Timer.create(
    //   description: 'API integration session',
    //   projectId: project1.id,
    //   taskId: task2.id,
    // );

    // addTimer(timer1);
    // addTimer(timer2);
  }

  // Timer Management
  void startTimer(String timerId) {
    final timer = state.timers.firstWhere((t) => t.id == timerId);
    final now = DateTime.now();

    final updatedTimer = timer.copyWith(
      status: TimerStatus.running,
      startedAt: now,
    );

    final updatedTimers = state.timers.map((t) {
      if (t.id == timerId) return updatedTimer;
      // Stop other running timers
      if (t.status == TimerStatus.running) {
        return t.copyWith(
          status: TimerStatus.paused,
          pausedAt: now,
        );
      }
      return t;
    }).toList();

    emit(state.copyWith(timers: updatedTimers));
    _startTimerTicker(updatedTimer);
  }

  void pauseTimer(String timerId) {
    final timer = state.timers.firstWhere((t) => t.id == timerId);
    final now = DateTime.now();

    final updatedTimer = timer.copyWith(
      status: TimerStatus.paused,
      pausedAt: now,
      totalTime: timer.totalTime + now.difference(timer.startedAt!),
    );

    final updatedTimers = state.timers.map((t) {
      return t.id == timerId ? updatedTimer : t;
    }).toList();

    emit(state.copyWith(timers: updatedTimers));
    _stopTimerTicker();
  }

  void stopTimer(String timerId) {
    final timer = state.timers.firstWhere((t) => t.id == timerId);
    final now = DateTime.now();

    var totalTime = timer.totalTime;
    if (timer.status == TimerStatus.running) {
      totalTime += now.difference(timer.startedAt!);
    }

    final updatedTimer = timer.copyWith(
      status: TimerStatus.completed,
      completedAt: now,
      totalTime: totalTime,
    );

    final updatedTimers = state.timers.map((t) {
      return t.id == timerId ? updatedTimer : t;
    }).toList();

    emit(state.copyWith(timers: updatedTimers));
    _stopTimerTicker();
  }

  void _startTimerTicker(Timer timer) {
    _stopTimerTicker();
    _timerTicker = async.Timer.periodic(const Duration(seconds: 1), (timer) {
      final runningTimer = state.timers.firstWhere(
        (t) => t.status == TimerStatus.running,
        orElse: () => throw StateError('No running timer'),
      );

      final now = DateTime.now();
      final updatedTotalTime =
          runningTimer.totalTime + now.difference(runningTimer.startedAt!);

      final updatedTimer = runningTimer.copyWith(
        totalTime: updatedTotalTime,
      );

      final updatedTimers = state.timers.map((t) {
        return t.id == runningTimer.id ? updatedTimer : t;
      }).toList();

      emit(state.copyWith(timers: updatedTimers));
    });
  }

  void _stopTimerTicker() {
    _timerTicker?.cancel();
    _timerTicker = null;
  }

  // Timer CRUD Operations
  void addTimer(Timer timer) {
    final updatedTimers = [...state.timers, timer];
    emit(state.copyWith(timers: updatedTimers));
  }

  void updateTimer(Timer timer) {
    final updatedTimers = state.timers.map((t) {
      return t.id == timer.id ? timer : t;
    }).toList();
    emit(state.copyWith(timers: updatedTimers));
  }

  void deleteTimer(String timerId) {
    final updatedTimers = state.timers.where((t) => t.id != timerId).toList();
    emit(state.copyWith(timers: updatedTimers));
  }

  // Project Management
  void addProject(Project project) {
    // Prevent adding a project with a duplicate id
    final exists = state.projects.any((p) => p.id == project.id);
    if (exists) return;
    final updatedProjects = [...state.projects, project];
    emit(state.copyWith(projects: updatedProjects));
  }

  void updateProject(Project project) {
    final updatedProjects = state.projects.map((p) {
      return p.id == project.id ? project : p;
    }).toList();
    emit(state.copyWith(projects: updatedProjects));
  }

  void deleteProject(String projectId) {
    final updatedProjects = state.projects
        .where((p) => p.id != projectId)
        .toList();
    emit(state.copyWith(projects: updatedProjects));
  }

  // Task Management
  void addTask(Task task) {
    // Prevent adding a task with a duplicate id
    final exists = state.tasks.any((t) => t.id == task.id);
    if (exists) return;
    final updatedTasks = [...state.tasks, task];
    emit(state.copyWith(tasks: updatedTasks));
  }

  void updateTask(Task task) {
    final updatedTasks = state.tasks.map((t) {
      return t.id == task.id ? task : t;
    }).toList();
    emit(state.copyWith(tasks: updatedTasks));
  }

  void deleteTask(String taskId) {
    final updatedTasks = state.tasks.where((t) => t.id != taskId).toList();
    emit(state.copyWith(tasks: updatedTasks));
  }

  // Getters
  List<Timer> get runningTimers =>
      state.timers.where((t) => t.status == TimerStatus.running).toList();

  List<Timer> get favoriteTimers =>
      state.timers.where((t) => t.isFavorite).toList();

  List<Task> getTasksForProject(String projectId) =>
      state.tasks.where((t) => t.projectId == projectId).toList();

  List<Timer> getTimersForTask(String taskId) =>
      state.timers.where((t) => t.taskId == taskId).toList();

  // Clear all data (useful for testing or resetting)
  void clearAllData() {
    emit(const TimerState());
  }

  @override
  Future<void> close() {
    _stopTimerTicker();
    return super.close();
  }
}
