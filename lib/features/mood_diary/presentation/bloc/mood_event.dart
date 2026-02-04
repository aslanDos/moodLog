import 'package:equatable/equatable.dart';

import '../../domain/entities/mood_entry.dart';

abstract class MoodEvent extends Equatable {
  const MoodEvent();

  @override
  List<Object?> get props => [];
}

class LoadMoodEntries extends MoodEvent {
  const LoadMoodEntries();
}

class LoadMoodEntriesByDateRange extends MoodEvent {
  final DateTime start;
  final DateTime end;

  const LoadMoodEntriesByDateRange({
    required this.start,
    required this.end,
  });

  @override
  List<Object?> get props => [start, end];
}

class AddMoodEntry extends MoodEvent {
  final MoodEntry entry;

  const AddMoodEntry({required this.entry});

  @override
  List<Object?> get props => [entry];
}

class UpdateMoodEntry extends MoodEvent {
  final MoodEntry entry;

  const UpdateMoodEntry({required this.entry});

  @override
  List<Object?> get props => [entry];
}

class DeleteMoodEntry extends MoodEvent {
  final String id;

  const DeleteMoodEntry({required this.id});

  @override
  List<Object?> get props => [id];
}
