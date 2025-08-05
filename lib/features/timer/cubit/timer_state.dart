part of 'timer_cubit.dart';

class TimerState extends Equatable {
  const TimerState({
    this.timers = const [],
    this.tasks = const [],
    this.projects = const [],
  });

  factory TimerState.fromJson(Map<String, dynamic> json) {
    return TimerState(
      timers:
          (json['timers'] as List<dynamic>?)
              ?.map(
                (timerJson) =>
                    Timer.fromJson(timerJson as Map<String, dynamic>),
              )
              .toList() ??
          [],

      tasks:
          (json['tasks'] as List<dynamic>?)
              ?.map(
                (taskJson) => Task.fromJson(taskJson as Map<String, dynamic>),
              )
              .toList() ??
          [],
      projects:
          (json['projects'] as List<dynamic>?)
              ?.map(
                (projectJson) =>
                    Project.fromJson(projectJson as Map<String, dynamic>),
              )
              .toList() ??
          [],
    );
  }
  final List<Timer> timers;
  final List<Task> tasks;
  final List<Project> projects;

  TimerState copyWith({
    List<Timer>? timers,
    List<Task>? tasks,
    List<Project>? projects,
  }) {
    return TimerState(
      timers: timers ?? this.timers,
      tasks: tasks ?? this.tasks,
      projects: projects ?? this.projects,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'timers': timers.map((timer) => timer.toJson()).toList(),
      'tasks': tasks.map((task) => task.toJson()).toList(),
      'projects': projects.map((project) => project.toJson()).toList(),
    };
  }

  @override
  List<Object?> get props => [timers, tasks, projects];
}
