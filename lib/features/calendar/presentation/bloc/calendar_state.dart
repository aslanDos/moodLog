import 'package:equatable/equatable.dart';

enum CalendarViewMode { monthList, yearGrid }

class CalendarState extends Equatable {
  final CalendarViewMode viewMode;
  final int scrollTargetYear;
  final int scrollTargetMonth;

  /// Incremented on every navigation event so BlocListener always fires,
  /// even when the target year/month stays the same.
  final int scrollId;

  const CalendarState({
    this.viewMode = CalendarViewMode.monthList,
    required this.scrollTargetYear,
    required this.scrollTargetMonth,
    this.scrollId = 0,
  });

  CalendarState copyWith({
    CalendarViewMode? viewMode,
    int? scrollTargetYear,
    int? scrollTargetMonth,
    int? scrollId,
  }) {
    return CalendarState(
      viewMode: viewMode ?? this.viewMode,
      scrollTargetYear: scrollTargetYear ?? this.scrollTargetYear,
      scrollTargetMonth: scrollTargetMonth ?? this.scrollTargetMonth,
      scrollId: scrollId ?? this.scrollId,
    );
  }

  @override
  List<Object?> get props => [viewMode, scrollTargetYear, scrollTargetMonth, scrollId];
}
