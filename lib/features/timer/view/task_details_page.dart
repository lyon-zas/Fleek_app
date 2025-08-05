import 'package:fleek/app/core/contants/utils/app_padding.dart';
import 'package:fleek/config/theme/app_colors.dart';
import 'package:fleek/config/theme/theme_extensions.dart';
import 'package:fleek/features/timer/cubit/timer_cubit.dart';
import 'package:fleek/features/timer/models/models.dart';
import 'package:fleek/features/timer/view/widgets/timer_list_item.dart';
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
              color: AppColors.surface.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Padding(
              padding: pad(both: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Task Details',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 16),
                  _buildDetailRow('Name', task.name),
                  if (task.description != null)
                    _buildDetailRow('Description', task.description!),
                  _buildDetailRow('Project', task.projectId),
                  if (task.deadline != null)
                    _buildDetailRow('Deadline', _formatDate(task.deadline!)),
                  if (task.assignedTo != null)
                    _buildDetailRow('Assigned to', task.assignedTo!),
                  _buildDetailRow('Created', _formatDate(task.createdAt)),
                ],
              ),
            ),
          ),

          Container(
            decoration: BoxDecoration(
              color: AppColors.surface.withValues(alpha: 0.08),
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
                    style: context.textTheme.bodyMedium,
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
    if (timers.isEmpty) {
      return const Center(
        child: Text(
          'No timers for this task yet.',
          style: TextStyle(
            fontSize: 16,
            color: AppColors.textSecondary,
          ),
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: timers.length,
      itemBuilder: (context, index) {
        final timer = timers[index];
        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: TimerListItem(timer: timer),
        );
      },
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100,
            child: Text(
              label,
              style: const TextStyle(
                fontWeight: FontWeight.w500,
                color: AppColors.textSecondary,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                color: AppColors.textPrimary,
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }
}
