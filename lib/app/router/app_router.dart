import 'package:fleek/app/router/routes.dart';
import 'package:fleek/features/time_sheets/view/time_sheet_page.dart';
import 'package:fleek/features/timer/timer.dart';
import 'package:fleek/l10n/l10n.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: AppRoutes.home,
    debugLogDiagnostics: true,
    redirect: (context, state) {
      return null;
    },
    errorBuilder: (context, state) => Scaffold(
      appBar: AppBar(title: Text(context.l10n.pageNotFound)),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              context.l10n.pageNotFoundMessage,
              style: const TextStyle(fontSize: 24),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => context.go(AppRoutes.home),
              child: Text(context.l10n.goHome),
            ),
          ],
        ),
      ),
    ),
    routes: [
      GoRoute(
        path: AppRoutes.home,
        name: 'home',
        builder: (context, state) => const TimeSheetPage(),
      ),
      GoRoute(
        path: AppRoutes.createTimer,
        name: 'createTimer',
        builder: (context, state) => const CreateTimerPage(),
      ),
      GoRoute(
        path: '${AppRoutes.taskDetails}/:${AppRouteParams.taskId}',
        name: 'taskDetails',
        builder: (context, state) {
          final taskId = state.pathParameters[AppRouteParams.taskId]!;
          return TaskDetailsPage(taskId: taskId);
        },
      ),
    ],
  );
}
