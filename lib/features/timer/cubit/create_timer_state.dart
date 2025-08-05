part of 'create_timer_cubit.dart';

class CreateTimerState extends Equatable {
  const CreateTimerState({
    this.selectedProjectId,
    this.selectedTaskId,
    this.description = '',
    this.isFavorite = false,
  });

  final String? selectedProjectId;
  final String? selectedTaskId;
  final String description;
  final bool isFavorite;

  CreateTimerState copyWith({
    String? selectedProjectId,
    String? selectedTaskId,
    String? description,
    bool? isFavorite,
  }) {
    return CreateTimerState(
      selectedProjectId: selectedProjectId ?? this.selectedProjectId,
      selectedTaskId: selectedTaskId ?? this.selectedTaskId,
      description: description ?? this.description,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }

  @override
  List<Object?> get props => [
    selectedProjectId,
    selectedTaskId,
    description,
    isFavorite,
  ];
}
