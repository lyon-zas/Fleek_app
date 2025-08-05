part of 'collapsible_timer_cubit.dart';

class CollapsibleTimerState extends Equatable {
  const CollapsibleTimerState({
    this.isExpanded = false,
  });

  factory CollapsibleTimerState.initial() => const CollapsibleTimerState();

  final bool isExpanded;

  CollapsibleTimerState copyWith({
    bool? isExpanded,
  }) {
    return CollapsibleTimerState(
      isExpanded: isExpanded ?? this.isExpanded,
    );
  }

  @override
  List<Object?> get props => [isExpanded];
}
