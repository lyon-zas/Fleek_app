import 'package:equatable/equatable.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';

part 'time_sheet_cubit_dart_state.dart';

class TimeSheetCubitDartCubit extends HydratedCubit<TimeSheetCubitDartState> {
  TimeSheetCubitDartCubit() : super(const TimeSheetTabChanged(1));

  @override
  TimeSheetCubitDartState? fromJson(Map<String, dynamic> json) {
    try {
      final type = json['type'] as String?;
      if (type == 'tab') {
        final tabIndex = json['tabIndex'];
        if (tabIndex is int) {
          return TimeSheetTabChanged(tabIndex);
        }
        return const TimeSheetTabChanged(1);
      } else if (type == 'route') {
        final route = json['route'];
        if (route is String) {
          return TimeSheetRouteChanged(route);
        }
        return const TimeSheetTabChanged(1);
      }
      return const TimeSheetTabChanged(1);
    } on Exception catch (_) {
      return const TimeSheetTabChanged(1);
    }
  }

  @override
  Map<String, dynamic>? toJson(TimeSheetCubitDartState state) {
    try {
      if (state is TimeSheetTabChanged) {
        return {
          'type': 'tab',
          'tabIndex': state.tabIndex,
        };
      } else if (state is TimeSheetRouteChanged) {
        return {
          'type': 'route',
          'route': state.route,
        };
      }
      return null;
    } on Exception catch (_) {
      return null;
    }
  }

  void changeTab(int tab) {
    emit(TimeSheetTabChanged(tab));
  }

  // Add route state management
  void setCurrentRoute(String route) {
    emit(TimeSheetRouteChanged(route));
  }

  String getCurrentRoute() {
    if (state is TimeSheetRouteChanged) {
      return (state as TimeSheetRouteChanged).route;
    }
    return '/'; // Default to home
  }
}
