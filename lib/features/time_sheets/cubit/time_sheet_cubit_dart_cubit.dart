import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'time_sheet_cubit_dart_state.dart';

class TimeSheetCubitDartCubit extends Cubit<TimeSheetCubitDartState> {
 TimeSheetCubitDartCubit() : super(const TimeSheetTabChanged(1));

  void changeTab(int tab) {
    emit(TimeSheetTabChanged(tab));
  }
}
