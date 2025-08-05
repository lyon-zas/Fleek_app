import 'package:fleek/app/router/routes.dart';
import 'package:fleek/features/time_sheets/view/time_sheet.dart';
import 'package:fleek/features/timer/timer.dart';
import 'package:go_router/go_router.dart';

class AppRouter {
  static GoRouter get router => GoRouter(
    initialLocation: AppRoutes.home,
    routes: [
      GoRoute(
        path: AppRoutes.home,
        builder: (context, state) => const TimeSheetPage(),
      ),

      GoRoute(
        path: AppRoutes.createTimer,
        builder: (context, state) => const CreateTimerPage(),
      ),
      GoRoute(
        path: '${AppRoutes.taskDetails}/:${AppRouteParams.taskId}',
        builder: (context, state) {
          final taskId = state.pathParameters[AppRouteParams.taskId]!;
          return TaskDetailsPage(taskId: taskId);
        },
      ),
    ],
  );
}
