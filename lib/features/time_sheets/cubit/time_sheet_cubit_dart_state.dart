part of 'time_sheet_cubit_dart_cubit.dart';

sealed class TimeSheetCubitDartState extends Equatable {
  const TimeSheetCubitDartState();

  @override
  List<Object> get props => [];
}

class TimeSheetTabChanged extends TimeSheetCubitDartState { 
  const TimeSheetTabChanged(this.tabIndex);
  final int tabIndex;

  @override
  List<Object> get props => [tabIndex];
}
