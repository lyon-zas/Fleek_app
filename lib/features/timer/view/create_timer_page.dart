import 'package:fleek/app/core/contants/utils/app_buttons/app_buttons.dart';
import 'package:fleek/app/core/contants/utils/app_padding.dart';
import 'package:fleek/app/core/contants/utils/sizes.dart';
import 'package:fleek/app/router/routes.dart';
import 'package:fleek/config/app_text_styles/app_text_styles.dart';
import 'package:fleek/config/theme/theme_extensions.dart';
import 'package:fleek/features/time_sheets/cubit/time_sheet_cubit_dart_cubit.dart';
import 'package:fleek/features/timer/cubit/create_timer_cubit.dart';
import 'package:fleek/features/timer/cubit/timer_cubit.dart';
import 'package:fleek/features/timer/view/widgets/custom_drop_down.dart';
import 'package:fleek/l10n/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class CreateTimerPage extends StatelessWidget {
  const CreateTimerPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CreateTimerCubit(),
      child: Container(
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
              builder: (context, timerState) {
                return BlocBuilder<CreateTimerCubit, CreateTimerState>(
                  builder: (context, createTimerState) {
                    return Padding(
                      padding: pad(both: 16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Project Dropdown
                          CustomDropdown(
                            label: context.l10n.project,
                            value: createTimerState.selectedProjectId,
                            items: timerState.projects.map((project) {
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
                              context
                                  .read<CreateTimerCubit>()
                                  .setSelectedProject(value);
                            },
                          ),

                          gapH24,

                          // Task Dropdown
                          CustomDropdown(
                            label: context.l10n.task,
                            value: createTimerState.selectedTaskId,
                            items: createTimerState.selectedProjectId != null
                                ? timerState.tasks
                                      .where(
                                        (task) =>
                                            task.projectId ==
                                            createTimerState.selectedProjectId,
                                      )
                                      .map((task) {
                                        return DropdownMenuItem<String>(
                                          value: task.id,
                                          child: Text(
                                            task.name,
                                            style: AppTextStyles.bodyLarge
                                                .copyWith(
                                                  color: context
                                                      .colorScheme
                                                      .onSurface,
                                                ),
                                          ),
                                        );
                                      })
                                      .toList()
                                : [],
                            onChanged: (value) {
                              context.read<CreateTimerCubit>().setSelectedTask(
                                value,
                              );
                            },
                          ),
                          gapH24,

                          // Description Field
                          _buildTextField(
                            context,
                            label: context.l10n.description,
                            controller: context
                                .read<CreateTimerCubit>()
                                .descriptionController,
                            onChanged: (value) {
                              context.read<CreateTimerCubit>().setDescription(
                                value,
                              );
                            },
                          ),
                          gapH24,

                          // Make Favorite Checkbox
                          _buildFavoriteCheckbox(
                            context,
                            value: createTimerState.isFavorite,
                            onChanged: (value) {
                              context.read<CreateTimerCubit>().setFavorite(
                                isFavorite: value ?? false,
                              );
                            },
                          ),
                          gapH32,

                          const Spacer(),
                          AppButton.primaryBtn(
                            label: context.l10n.createTimer,
                            onTap: () => _createTimer(context),
                            context: context,
                          ),
                        ],
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(
    BuildContext context, {
    required String label,
    required TextEditingController controller,
    required ValueChanged<String> onChanged,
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
        onChanged: onChanged,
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
            color: context.colorScheme.onSurface,
          ),
        ),
      ),
    );
  }

  Widget _buildFavoriteCheckbox(
    BuildContext context, {
    required bool value,
    required ValueChanged<bool?> onChanged,
  }) {
    return Row(
      children: [
        Checkbox(
          value: value,
          onChanged: onChanged,
          activeColor: context.colorScheme.primary,
          checkColor: context.colorScheme.onPrimary,
        ),
        gapW8,
        Text(
          context.l10n.makeFavorite,
          style: AppTextStyles.bodyLarge.copyWith(
            color: context.colorScheme.onSurface,
          ),
        ),
      ],
    );
  }

  void _createTimer(BuildContext context) {
    final createTimerCubit = context.read<CreateTimerCubit>();

    if (!createTimerCubit.isFormValid) {
      return;
    }

    createTimerCubit.createTimer(context);

    // Navigate back to home
    context.read<TimeSheetCubitDartCubit>().setCurrentRoute(AppRoutes.home);
    context.go(AppRoutes.home);
  }
}
