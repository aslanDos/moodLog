import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/utils/date_utils.dart';
import '../../../mood_diary/domain/entities/mood_entry.dart';
import '../../../mood_diary/presentation/bloc/mood_bloc.dart';
import '../../../mood_diary/presentation/bloc/mood_event.dart';
import '../../../mood_diary/presentation/bloc/mood_state.dart';
import '../bloc/calendar_bloc.dart';
import '../bloc/calendar_event.dart';
import '../bloc/calendar_state.dart';
import '../widgets/calendar_month.dart';
import '../widgets/compact_calendar_month.dart';

class CalendarPage extends StatefulWidget {
  const CalendarPage({super.key});

  @override
  State<CalendarPage> createState() => _CalendarPageState();
}

class _CalendarPageState extends State<CalendarPage> {
  late final DateTime _now;
  late final int _startYear;
  static const int _totalYears = 3;

  final Map<String, GlobalKey> _monthKeys = {};
  final Map<int, GlobalKey> _yearKeys = {};

  @override
  void initState() {
    super.initState();
    _now = DateTime.now();
    _startYear = _now.year - 1;
    context.read<MoodBloc>().add(const LoadMoodEntries());
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _scrollTo(_monthKey(_now.year, _now.month));
    });
  }

  // --- Key helpers ---

  GlobalKey _monthKey(int y, int m) =>
      _monthKeys.putIfAbsent('$y-$m', () => GlobalKey());

  GlobalKey _yearKey(int y) => _yearKeys.putIfAbsent(y, () => GlobalKey());

  void _scrollTo(GlobalKey key) {
    final ctx = key.currentContext;
    if (ctx != null) {
      Scrollable.ensureVisible(ctx, duration: Duration.zero, alignment: 0.0);
    }
  }

  // --- Callbacks ---

  void _onDayTap(DateTime date) {
    final entries = context.read<MoodBloc>().state.entries;
    final existing = entries.cast<MoodEntry?>().firstWhere(
      (e) =>
          e!.dateTime.year == date.year &&
          e.dateTime.month == date.month &&
          e.dateTime.day == date.day,
      orElse: () => null,
    );
    context.push('/mood_diary', extra: {'date': date, 'entry': existing});
  }

  void _handleCalendarStateChange(CalendarState calState) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (calState.viewMode == CalendarViewMode.yearGrid) {
        _scrollTo(_yearKey(calState.scrollTargetYear));
      } else {
        _scrollTo(
          _monthKey(calState.scrollTargetYear, calState.scrollTargetMonth),
        );
      }
    });
  }

  // --- Build ---

  @override
  Widget build(BuildContext context) {
    return BlocListener<CalendarBloc, CalendarState>(
      listener: (context, calState) => _handleCalendarStateChange(calState),
      child: BlocBuilder<MoodBloc, MoodState>(
        builder: (context, moodState) {
          final cache = AppDateUtils.buildEntryDaysCache(moodState.entries);

          return BlocBuilder<CalendarBloc, CalendarState>(
            builder: (context, calState) {
              final isYearGrid = calState.viewMode == CalendarViewMode.yearGrid;

              return Scaffold(
                backgroundColor: AppColors.background,
                appBar: AppBar(
                  backgroundColor: AppColors.background,
                  elevation: 0,
                  scrolledUnderElevation: 0,
                  leading: IconButton(
                    onPressed: () => context.pop(),
                    icon: const Icon(Icons.close, color: AppColors.gray2),
                  ),
                  actions: [
                    GestureDetector(
                      onTap: () => context.read<CalendarBloc>().add(
                        const ScrollToToday(),
                      ),
                      child: Text(
                        'Сегодня',
                        style: GoogleFonts.nunito(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: AppColors.gray2,
                        ),
                      ),
                    ),

                    SizedBox(width: AppSpacing.md),
                  ],
                ),
                body: SafeArea(
                  child: Column(
                    children: [
                      if (!isYearGrid) _buildWeekdayRow(),
                      Expanded(
                        child: isYearGrid
                            ? _buildYearGridView(cache)
                            : _buildMonthListView(cache),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }

  Widget _buildWeekdayRow() {
    return Padding(
      padding: const EdgeInsets.only(
        left: AppSpacing.md,
        right: AppSpacing.md,
        bottom: AppSpacing.s,
      ),
      child: Row(
        children: AppDateUtils.weekDays
            .map(
              (d) => Expanded(
                child: Center(
                  child: Text(
                    d,
                    style: GoogleFonts.nunito(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: AppColors.gray2,
                    ),
                  ),
                ),
              ),
            )
            .toList(),
      ),
    );
  }

  Widget _buildMonthListView(Map<String, Set<int>> cache) {
    return SingleChildScrollView(
      child: Column(
        children: [
          for (int y = _startYear; y < _startYear + _totalYears; y++)
            for (int m = 1; m <= 12; m++)
              CalendarMonth(
                key: _monthKey(y, m),
                year: y,
                month: m,
                entryDays: AppDateUtils.entryDaysFor(cache, y, m),
                today: _now,
                onDayTap: _onDayTap,
                onYearTap: () =>
                    context.read<CalendarBloc>().add(SwitchToYearGrid(year: y)),
              ),
        ],
      ),
    );
  }

  Widget _buildYearGridView(Map<String, Set<int>> cache) {
    return SingleChildScrollView(
      child: Column(
        children: [
          for (int y = _startYear; y < _startYear + _totalYears; y++)
            _buildYearSection(y, cache),
        ],
      ),
    );
  }

  Widget _buildYearSection(int year, Map<String, Set<int>> cache) {
    return Padding(
      key: _yearKey(year),
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
      child: Column(
        children: [
          const SizedBox(height: AppSpacing.l),
          Text(
            '$year',
            style: GoogleFonts.nunito(
              fontSize: 24,
              fontWeight: FontWeight.w800,
              color: AppColors.primaryText,
            ),
          ),
          const SizedBox(height: AppSpacing.m),
          for (int row = 0; row < 6; row++)
            Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.m),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: CompactCalendarMonth(
                      year: year,
                      month: row * 2 + 1,
                      entryDays: AppDateUtils.entryDaysFor(
                        cache,
                        year,
                        row * 2 + 1,
                      ),
                      today: _now,
                      onTap: () => context.read<CalendarBloc>().add(
                        SwitchToMonthList(year: year, month: row * 2 + 1),
                      ),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.s),
                  Expanded(
                    child: CompactCalendarMonth(
                      year: year,
                      month: row * 2 + 2,
                      entryDays: AppDateUtils.entryDaysFor(
                        cache,
                        year,
                        row * 2 + 2,
                      ),
                      today: _now,
                      onTap: () => context.read<CalendarBloc>().add(
                        SwitchToMonthList(year: year, month: row * 2 + 2),
                      ),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
