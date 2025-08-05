import 'package:fleek/app/router/routes.dart';
import 'package:fleek/features/time_sheets/view/time_sheet_page.dart';
import 'package:fleek/features/timer/timer.dart';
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
      appBar: AppBar(title: const Text('Page Not Found')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Page not found', style: TextStyle(fontSize: 24)),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => context.go(AppRoutes.home),
              child: const Text('Go Home'),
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
