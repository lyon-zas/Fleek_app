import 'package:fleek/app/core/contants/utils/app_padding.dart';
import 'package:fleek/app/core/contants/utils/sizes.dart';
import 'package:fleek/config/app_text_styles/app_text_styles.dart';
import 'package:fleek/config/theme/theme_extensions.dart';
import 'package:fleek/features/timer/cubit/timer_cubit.dart';
import 'package:fleek/features/timer/models/models.dart';
import 'package:fleek/features/timer/view/widgets/collapsible_timer_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TaskDetailsPage extends StatefulWidget {
  const TaskDetailsPage({
    required this.taskId,
    super.key,
  });
  final String taskId;

  @override
  State<TaskDetailsPage> createState() => _TaskDetailsPageState();
}

class _TaskDetailsPageState extends State<TaskDetailsPage>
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
    return BlocBuilder<TimerCubit, TimerState>(
      builder: (context, state) {
        // Handle case when task is not found
        final task = state.tasks.firstWhere(
          (t) => t.id == widget.taskId,
          orElse: () => Task.create(
            name: 'Task not found',
            description: 'This task could not be found',
            projectId: 'unknown',
          ),
        );

        final taskTimers = state.timers
            .where((t) => t.taskId == widget.taskId)
            .toList();

        return Container(
          decoration: BoxDecoration(
            gradient: context.backgroundGradient,
          ),
          child: Scaffold(
            backgroundColor: Colors.transparent,
            appBar: AppBar(
              title: Text(task.name),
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
                tabs: const [
                  Tab(text: 'Timesheets'),
                  Tab(text: 'Details'),
                ],
              ),
            ),
            body: TabBarView(
              controller: _tabController,
              children: [
                _buildTimesheetsTab(context, taskTimers),
                _buildDetailsTab(context, task),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildDetailsTab(BuildContext context, Task task) {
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
                    'Project',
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
                          context.read<TimerCubit>().getProjectName(
                            task.projectId,
                          ),
                          style: AppTextStyles.titleMedium,
                        ),
                      ),
                    ],
                  ),
                  gapH16,
                  if (task.deadline != null)
                    _buildDetailColumn('Deadline', _formatDate(task.deadline!)),
                  if (task.assignedTo != null)
                    _buildDetailColumn('Assigned to', task.assignedTo!),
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
                    'Description',
                    style: context.textTheme.bodyMedium,
                  ),
                  Text(
                    task.description ?? '',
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

  Widget _buildTimesheetsTab(BuildContext context, List<Timer> timers) {
    // Separate active and completed timers
    final activeTimers = timers
        .where((t) => t.status != TimerStatus.completed)
        .toList();
    final completedTimers = timers
        .where((t) => t.status == TimerStatus.completed)
        .toList();

    if (activeTimers.isEmpty && completedTimers.isEmpty) {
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
              'No timers for this task yet.',
              style: AppTextStyles.bodyLarge.copyWith(
                color: context.colorScheme.onSurfaceVariant,
              ),
            ),
            gapH8,
            Text(
              'Create a timer to start tracking time for this task.',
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
        if (activeTimers.isNotEmpty) ...[
          ...activeTimers.map(
            (timer) => CollapsibleTimerItem(timer: timer),
          ),
        ],

        // Completed Timers Section
        if (completedTimers.isNotEmpty) ...[
          Text('Completed Records', style: AppTextStyles.bodySmall),
          gapH8,
          ...completedTimers.map(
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

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }
}
