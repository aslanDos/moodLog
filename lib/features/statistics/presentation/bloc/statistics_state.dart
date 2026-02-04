import 'package:equatable/equatable.dart';

enum StatisticsStatus { initial, loading, success, failure }

class StatisticsState extends Equatable {
  final StatisticsStatus status;
  final int totalEntries;
  final int entriesThisWeek;
  final int entriesThisMonth;
  final double averageStress;
  final double averageSelfEsteem;

  /// Emotion → count, sorted by frequency descending.
  final Map<String, int> moodFrequency;
  final String? errorMessage;

  const StatisticsState({
    this.status = StatisticsStatus.initial,
    this.totalEntries = 0,
    this.entriesThisWeek = 0,
    this.entriesThisMonth = 0,
    this.averageStress = 0,
    this.averageSelfEsteem = 0,
    this.moodFrequency = const {},
    this.errorMessage,
  });

  StatisticsState copyWith({
    StatisticsStatus? status,
    int? totalEntries,
    int? entriesThisWeek,
    int? entriesThisMonth,
    double? averageStress,
    double? averageSelfEsteem,
    Map<String, int>? moodFrequency,
    String? errorMessage,
  }) {
    return StatisticsState(
      status: status ?? this.status,
      totalEntries: totalEntries ?? this.totalEntries,
      entriesThisWeek: entriesThisWeek ?? this.entriesThisWeek,
      entriesThisMonth: entriesThisMonth ?? this.entriesThisMonth,
      averageStress: averageStress ?? this.averageStress,
      averageSelfEsteem: averageSelfEsteem ?? this.averageSelfEsteem,
      moodFrequency: moodFrequency ?? this.moodFrequency,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [
        status,
        totalEntries,
        entriesThisWeek,
        entriesThisMonth,
        averageStress,
        averageSelfEsteem,
        moodFrequency,
        errorMessage,
      ];
}
