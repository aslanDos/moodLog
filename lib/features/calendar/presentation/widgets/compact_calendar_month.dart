import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/utils/date_utils.dart';

class CompactCalendarMonth extends StatelessWidget {
  final int year;
  final int month;
  final Set<int> entryDays;
  final DateTime today;
  final VoidCallback onTap;

  const CompactCalendarMonth({
    super.key,
    required this.year,
    required this.month,
    required this.entryDays,
    required this.today,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            AppDateUtils.monthNames[month - 1],
            style: GoogleFonts.nunito(
              fontSize: 14,
              fontWeight: FontWeight.w800,
              color: AppColors.primaryText,
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
          _DayGrid(
            year: year,
            month: month,
            entryDays: entryDays,
            today: today,
          ),
        ],
      ),
    );
  }
}

class _DayGrid extends StatelessWidget {
  final int year;
  final int month;
  final Set<int> entryDays;
  final DateTime today;

  const _DayGrid({
    required this.year,
    required this.month,
    required this.entryDays,
    required this.today,
  });

  static const double _cellHeight = 22;
  static const double _dotSize = 3;
  static const double _cellSize = 20;

  @override
  Widget build(BuildContext context) {
    final offset = AppDateUtils.startWeekday(year, month);
    final total = AppDateUtils.daysInMonth(year, month);
    final rows = <Widget>[];
    int day = 1;

    // First row (with leading blanks)
    rows.add(_buildRow(day, total, leadingBlanks: offset));
    day += 7 - offset;

    while (day <= total) {
      rows.add(_buildRow(day, total));
      day += 7;
    }

    return Column(children: rows);
  }

  Widget _buildRow(int startDay, int daysInMonth, {int leadingBlanks = 0}) {
    return Row(
      children: List.generate(7, (i) {
        if (i < leadingBlanks) {
          return const Expanded(child: SizedBox(height: _cellHeight));
        }
        final day = startDay + i - leadingBlanks;
        if (day > daysInMonth) {
          return const Expanded(child: SizedBox(height: _cellHeight));
        }
        return Expanded(child: _cell(day));
      }),
    );
  }

  Widget _cell(int day) {
    final isToday =
        year == today.year && month == today.month && day == today.day;
    final hasEntry = entryDays.contains(day);

    return SizedBox(
      height: _cellHeight,
      child: Center(
        child: Container(
          width: _cellSize,
          height: _cellSize,
          decoration: isToday
              ? BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.primary.withValues(alpha: 0.25),
                )
              : null,
          alignment: Alignment.center,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                '$day',
                style: GoogleFonts.nunito(
                  fontSize: 10,
                  fontWeight: FontWeight.w400,
                  color: AppColors.primaryText,
                  height: 1,
                ),
              ),
              if (hasEntry)
                Container(
                  width: _dotSize,
                  height: _dotSize,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.primary,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
