import 'package:fleek/app/core/contants/gen/assets.gen.dart';
import 'package:fleek/app/core/contants/utils/app_padding.dart';
import 'package:fleek/app/core/contants/utils/sizes.dart';
import 'package:fleek/app/router/routes.dart';
import 'package:fleek/config/app_text_styles/app_text_styles.dart';
import 'package:fleek/config/theme/app_colors.dart';
import 'package:fleek/config/theme/theme_extensions.dart';
import 'package:fleek/features/time_sheets/cubit/time_sheet_cubit_dart_cubit.dart';
import 'package:fleek/features/timer/cubit/timer_cubit.dart';
import 'package:fleek/features/timer/models/models.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class TimerListItem extends StatelessWidget {
  const TimerListItem({
    required this.timer,
    super.key,
  });
  final Timer timer;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TimerCubit, TimerState>(
      builder: (context, state) {
        final task = state.tasks.firstWhere((t) => t.id == timer.taskId);

        return GestureDetector(
          onTap: () {
            final route = '${AppRoutes.taskDetails}/${task.id}';
            context.read<TimeSheetCubitDartCubit>().setCurrentRoute(route);
            context.go(route);
          },
          child: Container(
            decoration: BoxDecoration(
              color: AppColors.surface.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Padding(
              padding: pad(both: 16),
              child: Row(
                children: [
                  // Colored indicator bar
                  Container(
                    width: 2,
                    // height: 80,
                    constraints: const BoxConstraints(
                      minHeight: 80,
                      maxHeight: 100,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFC629),
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  gapW8,

                  // Project and task information
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Task name with icon
                        Row(
                          children: [
                            if (timer.isFavorite)
                              AppAssets.icons.starIc.svg()
                            else
                              AppAssets.icons.starOutlined.svg(),

                            gapW4,
                            Expanded(
                              child: Text(
                                task.name,
                                style: AppTextStyles.titleMedium,
                                maxLines: 2,
                                overflow: TextOverflow.visible,
                              ),
                            ),
                          ],
                        ),
                        gapH4,

                        // Project name with icon
                        Row(
                          children: [
                            AppAssets.icons.taskIc.svg(),
                            gapW4,
                            Expanded(
                              child: Text(
                                state.projects
                                    .firstWhere((p) => p.id == task.projectId)
                                    .name,
                                style: AppTextStyles.bodyMedium,
                                maxLines: 2,
                                overflow: TextOverflow.visible,
                              ),
                            ),
                          ],
                        ),
                        gapH4,

                        // Task name with icon
                        Row(
                          children: [
                            AppAssets.icons.timelineIc.svg(),
                            gapW4,
                            Expanded(
                              child: Text(
                                _formatDeadline(
                                  task.deadline ?? DateTime.now(),
                                ),
                                style: AppTextStyles.bodyMedium,
                                maxLines: 2,
                                overflow: TextOverflow.visible,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  // Timer display and controls
                  Container(
                    width: 104,
                    height: 48,
                    decoration: BoxDecoration(
                      color: context.colorScheme.surface,
                      borderRadius: BorderRadius.circular(64),
                    ),
                    child: Padding(
                      padding: pad(both: 8),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // Timer display
                          SizedBox(
                            width: 44,
                            child: Text(
                              _formatDuration(timer.totalTime),
                              style: AppTextStyles.labelLarge.copyWith(
                                color: context.colorScheme.onPrimaryContainer,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ),

                          // Control button
                          GestureDetector(
                            onTap: () => _handleTimerAction(context),
                            child: Container(
                              padding: pad(both: 4),
                              child: Icon(
                                _getActionIcon(timer.status),
                                size: 20,
                                color: context.colorScheme.onPrimaryContainer,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  void _handleTimerAction(BuildContext context) {
    final cubit = context.read<TimerCubit>();
    switch (timer.status) {
      case TimerStatus.running:
        cubit.pauseTimer(timer.id);
      case TimerStatus.paused:
      case TimerStatus.stopped:
        cubit.startTimer(timer.id);
      case TimerStatus.completed:
        // Do nothing for completed timers
        break;
    }
  }

  IconData _getActionIcon(TimerStatus status) {
    switch (status) {
      case TimerStatus.running:
        return Icons.pause;
      case TimerStatus.paused:
      case TimerStatus.stopped:
        return Icons.play_arrow;
      case TimerStatus.completed:
        return Icons.check;
    }
  }

  String _formatDeadline(DateTime deadline) {
    final month = deadline.month.toString().padLeft(2, '0');
    final day = deadline.day.toString().padLeft(2, '0');
    final year = deadline.year;
    return 'Deadline $month/$day/$year';
  }

  String _formatDuration(Duration duration) {
    final hours = duration.inHours;
    final minutes = duration.inMinutes.remainder(60);
    final seconds = duration.inSeconds.remainder(60);

    String twoDigits(int n) => n.toString().padLeft(2, '0');

    if (hours > 0) {
      return '${twoDigits(hours)}:${twoDigits(minutes)}:${twoDigits(seconds)}';
    }
    return '${twoDigits(minutes)}:${twoDigits(seconds)}';
  }
}
