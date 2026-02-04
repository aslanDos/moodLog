import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/utils/date_utils.dart';
import 'calendar_day_cell.dart';

class CalendarMonth extends StatelessWidget {
  final int year;
  final int month;
  final Set<int> entryDays;
  final DateTime today;
  final void Function(DateTime date) onDayTap;
  final VoidCallback? onYearTap;

  const CalendarMonth({
    super.key,
    required this.year,
    required this.month,
    required this.entryDays,
    required this.today,
    required this.onDayTap,
    this.onYearTap,
  });

  bool _isFutureDay(int day) {
    final date = DateTime(year, month, day);
    final todayDate = DateTime(today.year, today.month, today.day);
    return date.isAfter(todayDate);
  }

  bool _isToday(int day) =>
      year == today.year && month == today.month && day == today.day;

  @override
  Widget build(BuildContext context) {
    final startWeekday = AppDateUtils.startWeekday(year, month);
    final daysInMonth = AppDateUtils.daysInMonth(year, month);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: AppSpacing.l),
          GestureDetector(
            onTap: onYearTap,
            child: Text(
              '$year',
              style: GoogleFonts.nunito(
                fontSize: 16,
                fontWeight: FontWeight.w400,
                color: AppColors.gray,
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            AppDateUtils.monthNames[month - 1],
            style: GoogleFonts.nunito(
              fontSize: 24,
              fontWeight: FontWeight.w800,
              color: AppColors.primaryText,
            ),
          ),
          const SizedBox(height: AppSpacing.m),
          _buildDaysGrid(startWeekday, daysInMonth),
        ],
      ),
    );
  }

  Widget _buildDaysGrid(int startWeekday, int daysInMonth) {
    final rows = <Widget>[];
    int day = 1;

    // First row with offset
    final firstRow = <Widget>[];
    for (int i = 0; i < 7; i++) {
      if (i < startWeekday) {
        firstRow.add(const Expanded(child: SizedBox(height: 52)));
      } else {
        final d = day;
        firstRow.add(
          Expanded(
            child: CalendarDayCell(
              day: d,
              isToday: _isToday(d),
              hasEntry: entryDays.contains(d),
              isDisabled: _isFutureDay(d),
              onTap: () => onDayTap(DateTime(year, month, d)),
            ),
          ),
        );
        day++;
      }
    }
    rows.add(Row(children: firstRow));

    // Remaining rows
    while (day <= daysInMonth) {
      final row = <Widget>[];
      for (int i = 0; i < 7; i++) {
        if (day <= daysInMonth) {
          final d = day;
          row.add(
            Expanded(
              child: CalendarDayCell(
                day: d,
                isToday: _isToday(d),
                hasEntry: entryDays.contains(d),
                isDisabled: _isFutureDay(d),
                onTap: () => onDayTap(DateTime(year, month, d)),
              ),
            ),
          );
          day++;
        } else {
          row.add(const Expanded(child: SizedBox(height: 52)));
        }
      }
      rows.add(Row(children: row));
    }

    return Column(children: rows);
  }
}
