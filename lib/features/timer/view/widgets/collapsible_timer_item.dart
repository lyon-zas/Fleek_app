import 'package:fleek/app/core/contants/gen/assets.gen.dart';
import 'package:fleek/app/core/contants/utils/app_padding.dart';
import 'package:fleek/app/core/contants/utils/sizes.dart';
import 'package:fleek/config/app_text_styles/app_text_styles.dart';
import 'package:fleek/config/theme/app_colors.dart';
import 'package:fleek/config/theme/theme_extensions.dart';
import 'package:fleek/features/timer/cubit/collapsible_timer_cubit.dart';
import 'package:fleek/features/timer/models/models.dart';
import 'package:fleek/features/timer/view/widgets/timer_action_button.dart';
import 'package:fleek/l10n/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CollapsibleTimerItem extends StatelessWidget {
  const CollapsibleTimerItem({
    required this.timer,
    super.key,
  });

  final Timer timer;

  String _getTimeText(CollapsibleTimerCubit cubit) {
    if (timer.status == TimerStatus.completed && timer.completedAt != null) {
      return 'Completed ${cubit.formatTime(timer.completedAt!)}';
    }
    return 'Start Time ${cubit.formatTime(timer.createdAt)}';
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CollapsibleTimerCubit(timer: timer),
      child: BlocBuilder<CollapsibleTimerCubit, CollapsibleTimerState>(
        builder: (context, state) {
          final cubit = context.read<CollapsibleTimerCubit>();

          return GestureDetector(
            onTap: cubit.toggleExpanded,
            child: Container(
              margin: const EdgeInsets.only(bottom: 16),
              padding: pad(both: 16),
              decoration: BoxDecoration(
                color: context.colorScheme.surface.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: context.colorScheme.outline.withValues(alpha: 0.12),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header - Always visible
                  Row(
                    children: [
                      if (timer.status == TimerStatus.completed) ...[
                        AppAssets.icons.checkIc.svg(),
                        gapW8,
                      ],

                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              cubit.getDayName(timer.createdAt),
                              style: AppTextStyles.bodySmall,
                            ),
                            gapH4,
                            Text(
                              cubit.formatDate(timer.createdAt),
                              style: AppTextStyles.titleMedium,
                            ),
                            gapH4,
                            Text(
                              _getTimeText(cubit),
                              style: AppTextStyles.bodySmall,
                            ),
                          ],
                        ),
                      ),
                      if (timer.status == TimerStatus.completed)
                        Container(
                          padding: pad(vert: 8, horiz: 12),
                          decoration: BoxDecoration(
                            color: context.colorScheme.surface.withValues(
                              alpha: 0.16,
                            ),
                            borderRadius: BorderRadius.circular(64),
                          ),
                          child: Text(
                            cubit.formatDuration(timer.totalTime),
                            style: AppTextStyles.labelLarge,
                          ),
                        ),
                    ],
                  ),

                  // Collapsible content
                  AnimatedSize(
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeInOut,
                    child: state.isExpanded
                        ? Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              gapH8,
                              if (timer.status != TimerStatus.completed)
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    // Duration display
                                    Text(
                                      cubit.formatDuration(timer.totalTime),
                                      style: AppTextStyles.displaySmall,
                                    ),

                                    // Action buttons or completion status

                                    // Show action buttons for active timers
                                    Row(
                                      children: [
                                        // Stop button
                                        TimerActionButton(
                                          icon: Icons.stop,
                                          onTap: () => cubit.stopTimer(context),
                                        ),
                                        gapW16,

                                        // Pause/Play button
                                        TimerActionButton(
                                          icon:
                                              timer.status ==
                                                  TimerStatus.running
                                              ? Icons.pause
                                              : Icons.play_arrow,
                                          onTap: () {
                                            if (timer.status ==
                                                TimerStatus.running) {
                                              cubit.pauseTimer(context);
                                            } else {
                                              cubit.startTimer(context);
                                            }
                                          },
                                          iconColor: AppColors.secondary0,
                                          backgroundColor:
                                              context.colorScheme.surface,
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              gapH16,

                              // Divider
                              Container(
                                height: 1,
                                color: context.colorScheme.surface.withValues(
                                  alpha: 0.16,
                                ),
                              ),
                              gapH16,

                              // Description header with edit icon
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    context.l10n.description,
                                    style: AppTextStyles.bodySmall,
                                  ),
                                  Container(
                                    padding: pad(both: 4),
                                    child: Icon(
                                      Icons.edit,
                                      size: 16,
                                      color: context.colorScheme.onSurface,
                                    ),
                                  ),
                                ],
                              ),
                              gapH4,

                              // Description text
                              Text(
                                timer.description,
                                style: AppTextStyles.bodyMedium,
                              ),
                              gapH4,

                              // Read More button
                              if (cubit.shouldShowReadMore)
                                InkWell(
                                  onTap: () {},
                                  child: Text(
                                    context.l10n.readMore,
                                    style: AppTextStyles.bodySmall,
                                  ),
                                ),
                            ],
                          )
                        : const SizedBox.shrink(),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
