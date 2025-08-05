import 'package:equatable/equatable.dart';
import 'package:fleek/features/timer/cubit/timer_cubit.dart';
import 'package:fleek/features/timer/models/models.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'create_timer_state.dart';

class CreateTimerCubit extends Cubit<CreateTimerState> {
  CreateTimerCubit() : super(const CreateTimerState());
  final TextEditingController descriptionController = TextEditingController();

  void setSelectedProject(String? projectId) {
    emit(
      state.copyWith(
        selectedProjectId: projectId,
      ),
    );
  }

  void setSelectedTask(String? taskId) {
    emit(state.copyWith(selectedTaskId: taskId));
  }

  void setDescription(String description) {
    descriptionController.text = description;
    emit(state.copyWith(description: description));
  }

  void setFavorite({required bool isFavorite}) {
    emit(state.copyWith(isFavorite: isFavorite));
  }

  void resetForm() {
    descriptionController.clear();
    emit(const CreateTimerState());
  }

  bool get isFormValid {
    return state.selectedProjectId != null &&
        state.selectedTaskId != null &&
        state.description.trim().isNotEmpty;
  }

  void createTimer(BuildContext context) {
    if (!isFormValid) return;

    final timer = Timer.create(
      description: state.description.trim(),
      projectId: state.selectedProjectId!,
      taskId: state.selectedTaskId!,
      isFavorite: state.isFavorite,
    );

    context.read<TimerCubit>().addTimer(timer);
    resetForm();
  }

  @override
  Future<void> close() {
    descriptionController.dispose();
    return super.close();
  }
}
