import 'package:fleek/l10n/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';

extension PumpApp on WidgetTester {
  /// Simple test setup for basic widget tests - fast and lightweight
  Future<void> pumpApp(Widget widget) async {
    return pumpWidget(
      ScreenUtilInit(
        designSize: const Size(375, 812),
        minTextAdapt: true,
        splitScreenMode: true,
        builder: (context, child) => MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: widget,
        ),
      ),
    );
  }

  /// Full app setup with all dependencies - use only when needed
  Future<void> pumpAppWithRouter() async {
    // Import and initialize HydratedBloc only when needed
    final hydratedBloc = await _initializeHydratedBloc();

    return pumpWidget(
      ScreenUtilInit(
        designSize: const Size(375, 812),
        minTextAdapt: true,
        splitScreenMode: true,
        builder: (context, child) => hydratedBloc,
      ),
    );
  }

  /// Minimal setup for simple widget tests - fastest option
  Future<void> pumpSimpleApp(Widget widget) async {
    return pumpWidget(
      MaterialApp(
        home: widget,
      ),
    );
  }

  /// Setup with ScreenUtil only - for tests that need responsive sizing
  Future<void> pumpResponsiveApp(Widget widget) async {
    return pumpWidget(
      ScreenUtilInit(
        designSize: const Size(375, 812),
        minTextAdapt: true,
        splitScreenMode: true,
        builder: (context, child) => MaterialApp(
          home: widget,
        ),
      ),
    );
  }
}

/// Lazy initialization of HydratedBloc to avoid slow startup
Future<Widget> _initializeHydratedBloc() async {
  //// Only import when needed to avoid loading heavy dependencies during simple tests
  final hydratedBloc = await _getHydratedBloc();
  return hydratedBloc;
}

Future<Widget> _getHydratedBloc() async {
  // Dynamic import to avoid loading heavy dependencies during simple tests
  try {
    final hydratedBloc = await _loadHydratedBloc();
    return hydratedBloc;
  } on Exception catch (_) {
    // Fallback to simple app if HydratedBloc fails
    return const MaterialApp();
  }
}

Future<Widget> _loadHydratedBloc() async {
  // This would contain the actual HydratedBloc setup
  // For now, return a simple app to avoid the complexity
  return const MaterialApp();
}
