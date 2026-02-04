import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../bloc/statistics_bloc.dart';
import '../bloc/statistics_state.dart';

class StatisticsContent extends StatelessWidget {
  const StatisticsContent({super.key});

  static const _emotionLabels = {
    'joy': 'Радость',
    'fear': 'Страх',
    'mad': 'Бешенство',
    'sad': 'Грусть',
    'calm': 'Спокойствие',
    'power': 'Сила',
  };

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<StatisticsBloc, StatisticsState>(
      builder: (context, state) {
        if (state.status == StatisticsStatus.loading) {
          return const Center(child: CircularProgressIndicator());
        }
        if (state.status == StatisticsStatus.failure) {
          return Center(
            child: Text(
              state.errorMessage ?? 'Ошибка загрузки',
              style: GoogleFonts.nunito(color: AppColors.primaryText),
            ),
          );
        }
        if (state.totalEntries == 0) {
          return Center(
            child: Text(
              'Нет записей',
              style: GoogleFonts.nunito(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: AppColors.gray,
              ),
            ),
          );
        }
        return _buildContent(state);
      },
    );
  }

  Widget _buildContent(StatisticsState state) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: AppSpacing.l),
          Row(
            children: [
              Expanded(
                child: _StatCard(
                  label: 'Всего',
                  value: '${state.totalEntries}',
                ),
              ),
              const SizedBox(width: AppSpacing.s),
              Expanded(
                child: _StatCard(
                  label: 'За неделю',
                  value: '${state.entriesThisWeek}',
                ),
              ),
              const SizedBox(width: AppSpacing.s),
              Expanded(
                child: _StatCard(
                  label: 'За месяц',
                  value: '${state.entriesThisMonth}',
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xxl),
          _sectionTitle('Средние показатели'),
          const SizedBox(height: AppSpacing.m),
          _AverageRow(label: 'Стресс', value: state.averageStress),
          const SizedBox(height: AppSpacing.m),
          _AverageRow(label: 'Самооценка', value: state.averageSelfEsteem),
          const SizedBox(height: AppSpacing.xxl),
          _sectionTitle('Частота настроений'),
          const SizedBox(height: AppSpacing.m),
          ...state.moodFrequency.entries.map(
            (e) => Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.s),
              child: _MoodFrequencyRow(
                emotion: e.key,
                count: e.value,
                total: state.totalEntries,
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.xxl),
        ],
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Text(
      title,
      style: GoogleFonts.nunito(
        fontSize: 16,
        fontWeight: FontWeight.w800,
        color: AppColors.primaryText,
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String label;
  final String value;

  const _StatCard({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.m,
        vertical: AppSpacing.l,
      ),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Text(
            value,
            style: GoogleFonts.nunito(
              fontSize: 24,
              fontWeight: FontWeight.w800,
              color: AppColors.primary,
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            label,
            style: GoogleFonts.nunito(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: AppColors.gray,
            ),
          ),
        ],
      ),
    );
  }
}

class _AverageRow extends StatelessWidget {
  final String label;
  final double value;

  const _AverageRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              label,
              style: GoogleFonts.nunito(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: AppColors.primaryText,
              ),
            ),
            Text(
              '${(value * 100).round()}%',
              style: GoogleFonts.nunito(
                fontSize: 14,
                fontWeight: FontWeight.w800,
                color: AppColors.primary,
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.xs),
        ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: LinearProgressIndicator(
            value: value,
            minHeight: 8,
            backgroundColor: AppColors.gray.withValues(alpha: 0.3),
            valueColor: const AlwaysStoppedAnimation<Color>(AppColors.primary),
          ),
        ),
      ],
    );
  }
}

class _MoodFrequencyRow extends StatelessWidget {
  final String emotion;
  final int count;
  final int total;

  const _MoodFrequencyRow({
    required this.emotion,
    required this.count,
    required this.total,
  });

  @override
  Widget build(BuildContext context) {
    final label = StatisticsContent._emotionLabels[emotion] ?? emotion;
    final ratio = total > 0 ? count / total : 0.0;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              label,
              style: GoogleFonts.nunito(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: AppColors.primaryText,
              ),
            ),
            Text(
              '$count',
              style: GoogleFonts.nunito(
                fontSize: 14,
                fontWeight: FontWeight.w800,
                color: AppColors.primaryText,
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.xs),
        ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: LinearProgressIndicator(
            value: ratio,
            minHeight: 8,
            backgroundColor: AppColors.gray4,
            valueColor: const AlwaysStoppedAnimation<Color>(AppColors.primary),
          ),
        ),
      ],
    );
  }
}
