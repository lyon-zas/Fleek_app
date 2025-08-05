import 'package:fleek/app/router/app_router.dart';
import 'package:fleek/config/theme/app_theme.dart';
import 'package:fleek/features/time_sheets/cubit/time_sheet_cubit_dart_cubit.dart';
import 'package:fleek/features/timer/cubit/timer_cubit.dart';
import 'package:fleek/l10n/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<TimerCubit>(
          create: (context) => TimerCubit(),
        ),
        BlocProvider<TimeSheetCubitDartCubit>(
          create: (context) => TimeSheetCubitDartCubit(),
        ),
      ],
      child: ScreenUtilInit(
        designSize: const Size(393, 852),
        minTextAdapt: true,
        child: MaterialApp.router(
          routerConfig: AppRouter.router,
          title: 'Fleek Timer',
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
        ),
      ),
    );
  }
}
