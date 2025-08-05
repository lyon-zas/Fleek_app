import 'package:fleek/app/core/contants/utils/app_buttons/app_buttons.dart';
import 'package:fleek/app/core/contants/utils/app_padding.dart';
import 'package:fleek/app/core/contants/utils/sizes.dart';
import 'package:fleek/app/router/routes.dart';
import 'package:fleek/config/app_text_styles/app_text_styles.dart';
import 'package:fleek/config/theme/theme_extensions.dart';
import 'package:fleek/features/time_sheets/cubit/time_sheet_cubit_dart_cubit.dart';
import 'package:fleek/features/timer/cubit/timer_cubit.dart';
import 'package:fleek/features/timer/models/models.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class CreateTimerPage extends StatefulWidget {
  const CreateTimerPage({super.key});

  @override
  State<CreateTimerPage> createState() => _CreateTimerPageState();
}

class _CreateTimerPageState extends State<CreateTimerPage> {
  String? selectedProjectId;
  String? selectedTaskId;
  final TextEditingController _descriptionController = TextEditingController();
  bool isFavorite = false;

  @override
  void initState() {
    super.initState();
    // Add sample data when page loads
  }

  @override
  void dispose() {
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: context.backgroundGradient,
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          title: Text(
            'Create Timer',
            style: AppTextStyles.headlineSmall.copyWith(
              color: context.colorScheme.onSurface,
            ),
          ),
          backgroundColor: Colors.transparent,
          elevation: 0,
          iconTheme: IconThemeData(
            color: context.colorScheme.onSurface,
          ),
        ),
        body: SafeArea(
          child: BlocBuilder<TimerCubit, TimerState>(
            builder: (context, state) {
              return Padding(
                padding: pad(both: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Project Dropdown
                    _buildDropdownField(
                      label: 'Project',
                      value: selectedProjectId,
                      items: state.projects.map((project) {
                        return DropdownMenuItem<String>(
                          value: project.id,
                          child: Text(
                            project.name,
                            style: AppTextStyles.bodyLarge.copyWith(
                              color: context.colorScheme.onSurface,
                            ),
                          ),
                        );
                      }).toList(),
                      onChanged: (value) {
                        setState(() {
                          selectedProjectId = value;
                          selectedTaskId =
                              null; // Reset task when project changes
                        });
                      },
                    ),
                    gapH8,

                    // Task Dropdown
                    _buildDropdownField(
                      label: 'Task',
                      value: selectedTaskId,
                      items: selectedProjectId != null
                          ? state.tasks
                                .where(
                                  (task) => task.projectId == selectedProjectId,
                                )
                                .map((task) {
                                  return DropdownMenuItem<String>(
                                    value: task.id,
                                    child: Text(
                                      task.name,
                                      style: AppTextStyles.bodyLarge.copyWith(
                                        color: context.colorScheme.onSurface,
                                      ),
                                    ),
                                  );
                                })
                                .toList()
                          : [],
                      onChanged: (value) {
                        setState(() {
                          selectedTaskId = value;
                        });
                      },
                    ),
                    gapH8,

                    // Description Field
                    _buildTextField(
                      label: 'Description',
                      controller: _descriptionController,
                      maxLines: 3,
                    ),
                    gapH8,

                    // Make Favorite Checkbox
                    _buildFavoriteCheckbox(),
                    gapH32,

                    const Spacer(),
                    AppButton.primaryBtn(
                      label: 'Create Timer',
                      onTap: _createTimer,
                      context: context,
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildDropdownField({
    required String label,
    required String? value,
    required List<DropdownMenuItem<String>> items,
    required ValueChanged<String?> onChanged,
  }) {
    return Container(
      width: double.infinity,
      height: 56,
      decoration: BoxDecoration(
        border: Border.all(
          color: context.colorScheme.outline.withValues(alpha: 0.16),
          width: 2,
        ),
        borderRadius: BorderRadius.circular(8),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          items: items,
          onChanged: onChanged,
          padding: pad(horiz: 16),
          icon: Icon(
            Icons.keyboard_arrow_down,
            color: context.colorScheme.onSurface,
          ),
          dropdownColor: context.colorScheme.surface.withValues(
            alpha: 0.12,
          ),

          hint: Text(
            label,
            style: AppTextStyles.bodyLarge.copyWith(
              color: context.colorScheme.surface,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required String label,
    required TextEditingController controller,
    int maxLines = 1,
  }) {
    return Container(
      width: double.infinity,
      constraints: BoxConstraints(
        minHeight: 56,
        maxHeight: maxLines > 1 ? 120 : 56,
      ),
      decoration: BoxDecoration(
        border: Border.all(
          color: context.colorScheme.outline.withValues(alpha: 0.16),
          width: 2,
        ),
        borderRadius: BorderRadius.circular(8),
      ),
      child: TextField(
        controller: controller,
        maxLines: maxLines,
        style: AppTextStyles.bodyLarge.copyWith(
          color: context.colorScheme.onSurface,
        ),
        decoration: InputDecoration(
          border: InputBorder.none,
          fillColor: Colors.transparent,
          contentPadding: pad(horiz: 16, vert: 16),
          hintText: label,
          hintStyle: AppTextStyles.bodyLarge.copyWith(
            color: context.colorScheme.onSurfaceVariant,
          ),
        ),
      ),
    );
  }

  Widget _buildFavoriteCheckbox() {
    return Row(
      children: [
        Checkbox(
          value: isFavorite,
          onChanged: (value) {
            setState(() {
              isFavorite = value ?? false;
            });
          },
          activeColor: context.colorScheme.primary,
          checkColor: context.colorScheme.onPrimary,
        ),
        gapW8,
        Text(
          'Make Favorite',
          style: AppTextStyles.bodyLarge.copyWith(
            color: context.colorScheme.onSurface,
          ),
        ),
      ],
    );
  }

  void _createTimer() {
    if (selectedProjectId == null ||
        selectedTaskId == null ||
        _descriptionController.text.trim().isEmpty) {
      return;
    }

    final timer = Timer.create(
      description: _descriptionController.text.trim(),
      projectId: selectedProjectId!,
      taskId: selectedTaskId!,
      isFavorite: isFavorite,
    );

    context.read<TimerCubit>().addTimer(timer);

    // Navigate back to home
    context.read<TimeSheetCubitDartCubit>().setCurrentRoute(AppRoutes.home);
    context.go(AppRoutes.home);
  }
}
