part of 'task_details_cubit.dart';

class TaskDetailsState extends Equatable {
  const TaskDetailsState({
    this.task,
    this.activeTimers = const [],
    this.completedTimers = const [],
    this.isLoading = true,
  });

  final Task? task;
  final List<Timer> activeTimers;
  final List<Timer> completedTimers;
  final bool isLoading;

  TaskDetailsState copyWith({
    Task? task,
    List<Timer>? activeTimers,
    List<Timer>? completedTimers,
    bool? isLoading,
  }) {
    return TaskDetailsState(
      task: task ?? this.task,
      activeTimers: activeTimers ?? this.activeTimers,
      completedTimers: completedTimers ?? this.completedTimers,
      isLoading: isLoading ?? this.isLoading,
    );
  }

  @override
  List<Object?> get props => [
    task,
    activeTimers,
    completedTimers,
    isLoading,
  ];
}
