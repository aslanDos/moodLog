import 'package:flutter_bloc/flutter_bloc.dart';

import 'calendar_event.dart';
import 'calendar_state.dart';

class CalendarBloc extends Bloc<CalendarEvent, CalendarState> {
  CalendarBloc({required int todayYear, required int todayMonth})
      : super(CalendarState(
          scrollTargetYear: todayYear,
          scrollTargetMonth: todayMonth,
        )) {
    on<SwitchToYearGrid>(_onSwitchToYearGrid);
    on<SwitchToMonthList>(_onSwitchToMonthList);
    on<ScrollToToday>(_onScrollToToday);

    _todayYear = todayYear;
    _todayMonth = todayMonth;
  }

  late final int _todayYear;
  late final int _todayMonth;

  void _onSwitchToYearGrid(SwitchToYearGrid event, Emitter<CalendarState> emit) {
    emit(state.copyWith(
      viewMode: CalendarViewMode.yearGrid,
      scrollTargetYear: event.year,
      scrollId: state.scrollId + 1,
    ));
  }

  void _onSwitchToMonthList(SwitchToMonthList event, Emitter<CalendarState> emit) {
    emit(state.copyWith(
      viewMode: CalendarViewMode.monthList,
      scrollTargetYear: event.year,
      scrollTargetMonth: event.month,
      scrollId: state.scrollId + 1,
    ));
  }

  void _onScrollToToday(ScrollToToday event, Emitter<CalendarState> emit) {
    emit(state.copyWith(
      viewMode: CalendarViewMode.monthList,
      scrollTargetYear: _todayYear,
      scrollTargetMonth: _todayMonth,
      scrollId: state.scrollId + 1,
    ));
  }
}
