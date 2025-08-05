import 'package:equatable/equatable.dart';
import 'package:fleek/features/timer/cubit/timer_cubit.dart';
import 'package:fleek/features/timer/models/models.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'collapsible_timer_state.dart';

class CollapsibleTimerCubit extends Cubit<CollapsibleTimerState> {
  CollapsibleTimerCubit({required this.timer})
    : super(CollapsibleTimerState.initial());

  final Timer timer;

  void toggleExpanded() {
    emit(state.copyWith(isExpanded: !state.isExpanded));
  }

  void stopTimer(BuildContext context) {
    context.read<TimerCubit>().stopTimer(timer.id);
  }

  void pauseTimer(BuildContext context) {
    context.read<TimerCubit>().pauseTimer(timer.id);
  }

  void startTimer(BuildContext context) {
    context.read<TimerCubit>().startTimer(timer.id);
  }

  String formatDuration(Duration duration) {
    final hours = duration.inHours;
    final minutes = duration.inMinutes.remainder(60);
    final seconds = duration.inSeconds.remainder(60);

    String twoDigits(int n) => n.toString().padLeft(2, '0');

    if (hours > 0) {
      return '${twoDigits(hours)}:${twoDigits(minutes)}:${twoDigits(seconds)}';
    }
    return '${twoDigits(minutes)}:${twoDigits(seconds)}';
  }

  String formatDate(DateTime date) {
    final day = date.day.toString().padLeft(2, '0');
    final month = date.month.toString().padLeft(2, '0');
    return '$day.$month.${date.year}';
  }

  String formatTime(DateTime date) {
    final hour = date.hour.toString().padLeft(2, '0');
    final minute = date.minute.toString().padLeft(2, '0');
    return '$hour:$minute';
  }

  String getDayName(DateTime date) {
    const days = [
      'Monday',
      'Tuesday',
      'Wednesday',
      'Thursday',
      'Friday',
      'Saturday',
      'Sunday',
    ];
    return days[date.weekday - 1];
  }

  bool get shouldShowReadMore => timer.description.length > 100;
}
