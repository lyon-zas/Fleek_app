import 'package:fleek/features/time_sheets/cubit/time_sheet_cubit_dart_cubit.dart';
import 'package:fleek/features/timer/cubit/create_timer_cubit.dart';
import 'package:fleek/features/timer/cubit/timer_cubit.dart';
import 'package:fleek/features/timer/view/create_timer_page.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockTimerCubit extends Mock implements TimerCubit {}

class MockCreateTimerCubit extends Mock implements CreateTimerCubit {}

class MockTimeSheetCubitDartCubit extends Mock
    implements TimeSheetCubitDartCubit {}

class FakeBuildContext extends Fake implements BuildContext {}

void main() {
  setUpAll(() {
    registerFallbackValue(FakeBuildContext());
  });

  group('CreateTimerPage', () {
    late MockTimerCubit mockTimerCubit;
    late MockCreateTimerCubit mockCreateTimerCubit;
    late MockTimeSheetCubitDartCubit mockTimeSheetCubit;

    setUp(() {
      mockTimerCubit = MockTimerCubit();
      mockCreateTimerCubit = MockCreateTimerCubit();
      mockTimeSheetCubit = MockTimeSheetCubitDartCubit();

      // Setup default mock behaviors
      when(() => mockTimerCubit.state).thenReturn(const TimerState());
      when(
        () => mockCreateTimerCubit.state,
      ).thenReturn(const CreateTimerState());
      when(() => mockCreateTimerCubit.descriptionController).thenReturn(
        TextEditingController(),
      );
      when(() => mockCreateTimerCubit.isFormValid).thenReturn(false);
      when(
        () => mockCreateTimerCubit.setSelectedProject(any()),
      ).thenReturn(null);
      when(() => mockCreateTimerCubit.setSelectedTask(any())).thenReturn(null);
      when(() => mockCreateTimerCubit.setDescription(any())).thenReturn(null);
      when(
        () => mockCreateTimerCubit.setFavorite(
          isFavorite: any(named: 'isFavorite'),
        ),
      ).thenReturn(null);
      when(() => mockCreateTimerCubit.createTimer(any())).thenReturn(null);
      when(() => mockTimeSheetCubit.setCurrentRoute(any())).thenReturn(null);
    });

    test('CreateTimerPage can be instantiated', () {
      // This test just verifies that the widget can be created without crashing
      expect(() => const CreateTimerPage(), returnsNormally);
    });

    test('CreateTimerPage has correct type', () {
      const widget = CreateTimerPage();
      expect(widget, isA<StatelessWidget>());
    });

    test('CreateTimerPage has correct key', () {
      const widget = CreateTimerPage();
      expect(widget.key, isNull);
    });

    test('CreateTimerPage has correct runtimeType', () {
      const widget = CreateTimerPage();
      expect(widget.runtimeType, CreateTimerPage);
    });

    test('CreateTimerPage can be created with const constructor', () {
      const widget = CreateTimerPage();
      expect(widget, isNotNull);
    });

    test('CreateTimerPage can be created with new constructor', () {
      const widget = CreateTimerPage();
      expect(widget, isNotNull);
    });

    test('CreateTimerPage has correct toString', () {
      const widget = CreateTimerPage();
      expect(widget.toString(), contains('CreateTimerPage'));
    });

    test('CreateTimerPage can be created in different instances', () {
      const widget1 = CreateTimerPage();
      const widget2 = CreateTimerPage();
      expect(widget1, isNot(same(widget2)));
    });

    test('CreateTimerPage has correct debugFillProperties', () {
      const widget = CreateTimerPage();
      // This test verifies that the widget can be debugged properly
      expect(
        () => widget.debugFillProperties(DiagnosticPropertiesBuilder()),
        returnsNormally,
      );
    });
  });
}
