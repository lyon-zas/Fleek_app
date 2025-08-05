import 'package:fleek/app/app.dart';
import 'package:fleek/l10n/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:path_provider/path_provider.dart';

extension PumpApp on WidgetTester {
  Future<void> pumpApp(Widget widget) async {
    // Initialize HydratedBloc for testing
    final storage = await HydratedStorage.build(
      storageDirectory:
          await getTemporaryDirectory() as HydratedStorageDirectory,
    );
    HydratedBloc.storage = storage;

    return pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: widget,
      ),
    );
  }

  Future<void> pumpAppWithRouter() async {
    // Initialize HydratedBloc for testing
    final storage = await HydratedStorage.build(
      storageDirectory:
          await getTemporaryDirectory() as HydratedStorageDirectory,
    );
    HydratedBloc.storage = storage;

    return pumpWidget(const App());
  }
}
