import 'package:equatable/equatable.dart';
import 'package:fleek/features/timer/cubit/timer_cubit.dart';
import 'package:fleek/features/timer/models/models.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'task_details_state.dart';

class TaskDetailsCubit extends Cubit<TaskDetailsState> {
  TaskDetailsCubit({
    required this.taskId,
    required this.timerCubit,
  }) : super(const TaskDetailsState()) {
    _loadTaskDetails();
    // Listen to timer cubit changes
    timerCubit.stream.listen((_) => _loadTaskDetails());
  }

  final String taskId;
  final TimerCubit timerCubit;

  void _loadTaskDetails() {
    final timerState = timerCubit.state;

    // Find the task
    final task = timerState.tasks.firstWhere(
      (t) => t.id == taskId,
      orElse: () => Task.create(
        name: 'Task not found', // This will be localized in the UI
        description:
            'This task could not be found', // This will be localized in the UI
        projectId: 'unknown', // This will be localized in the UI
      ),
    );

    // Get timers for this task
    final taskTimers = timerState.timers
        .where((t) => t.taskId == taskId)
        .toList();

    // Separate active and completed timers
    final activeTimers = taskTimers
        .where((t) => t.status != TimerStatus.completed)
        .toList();
    final completedTimers = taskTimers
        .where((t) => t.status == TimerStatus.completed)
        .toList();

    emit(
      state.copyWith(
        task: task,
        activeTimers: activeTimers,
        completedTimers: completedTimers,
        isLoading: false,
      ),
    );
  }

  void refreshTaskDetails() {
    emit(state.copyWith(isLoading: true));
    _loadTaskDetails();
  }

  String getProjectName(String projectId) {
    return timerCubit.getProjectName(projectId);
  }

  String formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }
}
