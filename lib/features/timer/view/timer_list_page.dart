import 'package:fleek/app/core/contants/utils/app_padding.dart';
import 'package:fleek/features/timer/cubit/timer_cubit.dart';
import 'package:fleek/features/timer/view/widgets/empty_timer.dart';
import 'package:fleek/features/timer/view/widgets/timer_list_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TimerListPage extends StatelessWidget {
  const TimerListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => TimerCubit()..addSampleData(),
      child: const TimerListView(),
    );
  }
}

class TimerListView extends StatelessWidget {
  const TimerListView({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: BlocBuilder<TimerCubit, TimerState>(
        builder: (context, state) {
          if (state.timers.isEmpty) {
            return const EmptyTimer();
          }

          return ListView.builder(
            padding: pad(horiz: 16),
            itemCount: state.timers.length,
            itemBuilder: (context, index) {
              final timer = state.timers[index];
              return Padding(
                padding: padOnly(bottom: 12, top: 12),
                child: TimerListItem(timer: timer),
              );
            },
          );
        },
      ),
    );
  }
}
