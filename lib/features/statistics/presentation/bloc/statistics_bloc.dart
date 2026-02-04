import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../mood_diary/domain/entities/mood_entry.dart';
import '../../../mood_diary/domain/repositories/mood_repository.dart';
import 'statistics_event.dart';
import 'statistics_state.dart';

class StatisticsBloc extends Bloc<StatisticsEvent, StatisticsState> {
  final MoodRepository repository;

  StatisticsBloc({required this.repository}) : super(const StatisticsState()) {
    on<LoadStatistics>(_onLoadStatistics);
  }

  Future<void> _onLoadStatistics(
    LoadStatistics event,
    Emitter<StatisticsState> emit,
  ) async {
    emit(state.copyWith(status: StatisticsStatus.loading));
    try {
      final entries = await repository.getAllEntries();
      emit(state.copyWith(
        status: StatisticsStatus.success,
        totalEntries: entries.length,
        entriesThisWeek: _countThisWeek(entries),
        entriesThisMonth: _countThisMonth(entries),
        averageStress: _average(entries, (e) => e.stressLevel),
        averageSelfEsteem: _average(entries, (e) => e.selfEsteem),
        moodFrequency: _buildMoodFrequency(entries),
      ));
    } catch (e) {
      emit(state.copyWith(
        status: StatisticsStatus.failure,
        errorMessage: e.toString(),
      ));
    }
  }

  int _countThisWeek(List<MoodEntry> entries) {
    final now = DateTime.now();
    final weekStart = now.subtract(Duration(days: now.weekday - 1));
    final start = DateTime(weekStart.year, weekStart.month, weekStart.day);
    return entries.where((e) => !e.dateTime.isBefore(start)).length;
  }

  int _countThisMonth(List<MoodEntry> entries) {
    final now = DateTime.now();
    final start = DateTime(now.year, now.month);
    return entries.where((e) => !e.dateTime.isBefore(start)).length;
  }

  double _average(List<MoodEntry> entries, double Function(MoodEntry) selector) {
    if (entries.isEmpty) return 0;
    return entries.map(selector).reduce((a, b) => a + b) / entries.length;
  }

  Map<String, int> _buildMoodFrequency(List<MoodEntry> entries) {
    final counts = <String, int>{};
    for (final entry in entries) {
      counts[entry.emotion] = (counts[entry.emotion] ?? 0) + 1;
    }
    final sorted = counts.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    return Map.fromEntries(sorted);
  }
}
