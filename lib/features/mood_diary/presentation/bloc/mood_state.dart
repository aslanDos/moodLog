import 'package:equatable/equatable.dart';

import '../../domain/entities/mood_entry.dart';

enum MoodStatus { initial, loading, success, failure }

class MoodState extends Equatable {
  final MoodStatus status;
  final List<MoodEntry> entries;
  final String? errorMessage;

  const MoodState({
    this.status = MoodStatus.initial,
    this.entries = const [],
    this.errorMessage,
  });

  MoodState copyWith({
    MoodStatus? status,
    List<MoodEntry>? entries,
    String? errorMessage,
  }) {
    return MoodState(
      status: status ?? this.status,
      entries: entries ?? this.entries,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, entries, errorMessage];
}
