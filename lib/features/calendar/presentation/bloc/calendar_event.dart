import 'package:equatable/equatable.dart';

abstract class CalendarEvent extends Equatable {
  const CalendarEvent();

  @override
  List<Object?> get props => [];
}

class SwitchToYearGrid extends CalendarEvent {
  final int year;

  const SwitchToYearGrid({required this.year});

  @override
  List<Object?> get props => [year];
}

class SwitchToMonthList extends CalendarEvent {
  final int year;
  final int month;

  const SwitchToMonthList({required this.year, required this.month});

  @override
  List<Object?> get props => [year, month];
}

class ScrollToToday extends CalendarEvent {
  const ScrollToToday();
}
