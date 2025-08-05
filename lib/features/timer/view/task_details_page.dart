import 'package:fleek/app/core/contants/utils/app_padding.dart';
import 'package:fleek/app/core/contants/utils/sizes.dart';
import 'package:fleek/config/app_text_styles/app_text_styles.dart';
import 'package:fleek/config/theme/theme_extensions.dart';
import 'package:fleek/features/timer/cubit/task_details_cubit.dart';
import 'package:fleek/features/timer/cubit/timer_cubit.dart';
import 'package:fleek/features/timer/models/models.dart';
import 'package:fleek/features/timer/view/widgets/collapsible_timer_item.dart';
import 'package:fleek/l10n/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TaskDetailsPage extends StatelessWidget {
  const TaskDetailsPage({
    required this.taskId,
    super.key,
  });

  final String taskId;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => TaskDetailsCubit(
        taskId: taskId,
        timerCubit: context.read<TimerCubit>(),
      ),
      child: const _TaskDetailsView(),
    );
  }
}

class _TaskDetailsView extends StatefulWidget {
  const _TaskDetailsView();

  @override
  State<_TaskDetailsView> createState() => _TaskDetailsViewState();
}

class _TaskDetailsViewState extends State<_TaskDetailsView>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TaskDetailsCubit, TaskDetailsState>(
      builder: (context, state) {
        if (state.isLoading) {
          return Container(
            decoration: BoxDecoration(
              gradient: context.backgroundGradient,
            ),
            child: const Scaffold(
              backgroundColor: Colors.transparent,
              body: Center(
                child: CircularProgressIndicator(),
              ),
            ),
          );
        }

        final task = state.task!;

        // Handle localized error messages for task not found
        final displayName = task.name == 'Task not found'
            ? context.l10n.taskNotFound
            : task.name;
        // final displayDescription =
        //     task.description == 'This task could not be found'
        //     ? context.l10n.taskNotFoundDescription
        //     : task.description;

        return Container(
          decoration: BoxDecoration(
            gradient: context.backgroundGradient,
          ),
          child: Scaffold(
            backgroundColor: Colors.transparent,
            appBar: AppBar(
              title: Text(displayName),
              backgroundColor: Colors.transparent,
              bottom: TabBar(
                controller: _tabController,
                padding: pad(horiz: 16),
                labelStyle: context.textTheme.labelLarge,
                indicatorColor: context.colorScheme.surface,
                indicatorSize: TabBarIndicatorSize.tab,
                indicatorPadding: pad(horiz: 30),
                dividerColor: context.colorScheme.outline.withValues(
                  alpha: 0.16,
                ),
                dividerHeight: 2,
                unselectedLabelStyle: context.textTheme.labelLarge,
                unselectedLabelColor: context.colorScheme.onSurface,
                tabs: [
                  Tab(text: context.l10n.timesheets),
                  Tab(text: context.l10n.details),
                ],
              ),
            ),
            body: TabBarView(
              controller: _tabController,
              children: [
                _buildTimesheetsTab(context, state),
                _buildDetailsTab(context, task, state),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildDetailsTab(
    BuildContext context,
    Task task,
    TaskDetailsState state,
  ) {
    final cubit = context.read<TaskDetailsCubit>();

    // Handle localized error messages for task not found
    final displayDescription =
        task.description == 'This task could not be found'
        ? context.l10n.taskNotFoundDescription
        : task.description;

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            decoration: BoxDecoration(
              color: context.colorScheme.surface.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Padding(
              padding: pad(both: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    context.l10n.project,
                    style: AppTextStyles.bodySmall,
                  ),
                  gapH4,
                  Row(
                    children: [
                      Container(
                        width: 2,
                        height: 24,
                        decoration: BoxDecoration(
                          color: const Color(0xFFFFC629),
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      gapW8,

                      // Project and task information
                      Expanded(
                        child: Text(
                          cubit.getProjectName(task.projectId),
                          style: AppTextStyles.titleMedium,
                        ),
                      ),
                    ],
                  ),
                  gapH16,
                  if (task.deadline != null)
                    _buildDetailColumn(
                      context.l10n.deadline,
                      cubit.formatDate(task.deadline!),
                    ),
                  if (task.assignedTo != null)
                    _buildDetailColumn(
                      context.l10n.assignedTo,
                      task.assignedTo!,
                    ),
                ],
              ),
            ),
          ),
          gapH8,
          Container(
            width: double.infinity,
            decoration: BoxDecoration(
              color: context.colorScheme.surface.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Padding(
              padding: pad(both: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    context.l10n.description,
                    style: context.textTheme.bodyMedium,
                  ),
                  Text(
                    displayDescription ?? '',
                    style: context.textTheme.titleSmall,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTimesheetsTab(BuildContext context, TaskDetailsState state) {
    if (state.activeTimers.isEmpty && state.completedTimers.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.timer_outlined,
              size: 48,
              color: context.colorScheme.onSurfaceVariant,
            ),
            gapH16,
            Text(
              context.l10n.noTimersForTask,
              style: AppTextStyles.bodyLarge.copyWith(
                color: context.colorScheme.onSurfaceVariant,
              ),
            ),
            gapH8,
            Text(
              context.l10n.createTimerForTask,
              style: AppTextStyles.bodyMedium.copyWith(
                color: context.colorScheme.onSurfaceVariant,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      );
    }

    return ListView(
      padding: pad(horiz: 16),
      children: [
        gapH20,
        // Active Timers Section
        if (state.activeTimers.isNotEmpty) ...[
          ...state.activeTimers.map(
            (timer) => CollapsibleTimerItem(timer: timer),
          ),
        ],

        // Completed Timers Section
        if (state.completedTimers.isNotEmpty) ...[
          Text(context.l10n.completedRecords, style: AppTextStyles.bodySmall),
          gapH8,
          ...state.completedTimers.map(
            (timer) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: CollapsibleTimerItem(timer: timer),
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildDetailColumn(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: AppTextStyles.bodySmall),
          Text(value, style: AppTextStyles.titleMedium),
        ],
      ),
    );
  }
}
