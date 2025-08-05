import 'package:fleek/app/core/contants/utils/app_padding.dart';
import 'package:fleek/app/router/routes.dart';
import 'package:fleek/config/app_text_styles/app_text_styles.dart';
import 'package:fleek/config/theme/theme_extensions.dart';
import 'package:fleek/features/time_sheets/cubit/time_sheet_cubit_dart_cubit.dart';
import 'package:fleek/features/timer/timer.dart';
import 'package:fleek/l10n/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class TimeSheetPage extends StatelessWidget {
  const TimeSheetPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => TimeSheetCubitDartCubit(),
      child: const TimeSheetView(),
    );
  }
}

class TimeSheetView extends StatelessWidget {
  const TimeSheetView({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    final tabs = [
      Tab(text: l10n.favourites),
      Tab(text: l10n.oddo),
      Tab(text: l10n.local),
    ];

    final tabViews = <Widget>[
      Center(child: Text(l10n.favourites)),
      const TimerListPage(),
      Center(child: Text(l10n.local)),
    ];

    return BlocBuilder<TimeSheetCubitDartCubit, TimeSheetCubitDartState>(
      builder: (context, state) {
        final currentTabIndex = state is TimeSheetTabChanged
            ? state.tabIndex
            : 0;

        return DefaultTabController(
          length: tabs.length,
          initialIndex: currentTabIndex,
          child: Builder(
            builder: (context) {
              final tabController = DefaultTabController.of(context);
              if (tabController.index != currentTabIndex) {
                tabController.animateTo(currentTabIndex);
              }

              return Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  gradient: context.backgroundGradient,
                ),
                child: Scaffold(
                  backgroundColor: Colors.transparent,
                  appBar: AppBar(
                    elevation: 0,
                    title: Text(
                      l10n.timeSheetAppBarTitle,
                      style: AppTextStyles.headlineLarge,
                    ),
                    centerTitle: false,
                    backgroundColor: Colors.transparent,
                    actions: [
                      Padding(
                        padding: const EdgeInsets.only(right: 16),
                        child: GestureDetector(
                          onTap: () {
                            GoRouter.of(context).push(
                              AppRoutes.createTimer,
                            );
                          },
                          child: Container(
                            width: 48,
                            height: 48,
                            decoration: BoxDecoration(
                              color: context.colorScheme.surface.withAlpha(40),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Icon(
                              Icons.add,
                              color: context.colorScheme.onSurface,
                            ),
                          ),
                        ),
                      ),
                    ],
                    bottom: TabBar(
                      onTap: (index) {
                        context.read<TimeSheetCubitDartCubit>().changeTab(
                          index,
                        );
                      },
                      padding: pad(horiz: 16),
                      labelStyle: context.textTheme.labelLarge,
                      indicatorColor: context.colorScheme.surface,
                      indicatorSize: TabBarIndicatorSize.tab,
                      indicatorPadding: pad(horiz: 16),
                      dividerColor: context.colorScheme.outline.withValues(
                        alpha: 0.16,
                      ),
                      dividerHeight: 2,
                      unselectedLabelStyle: context.textTheme.labelLarge,
                      unselectedLabelColor: context.colorScheme.onSurface,
                      tabs: tabs,
                    ),
                  ),
                  body: TabBarView(
                    physics: const NeverScrollableScrollPhysics(),
                    children: tabViews,
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }
}
