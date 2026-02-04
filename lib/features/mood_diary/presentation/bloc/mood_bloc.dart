import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/repositories/mood_repository.dart';
import 'mood_event.dart';
import 'mood_state.dart';

class MoodBloc extends Bloc<MoodEvent, MoodState> {
  final MoodRepository repository;

  MoodBloc({required this.repository}) : super(const MoodState()) {
    on<LoadMoodEntries>(_onLoadMoodEntries);
    on<LoadMoodEntriesByDateRange>(_onLoadMoodEntriesByDateRange);
    on<AddMoodEntry>(_onAddMoodEntry);
    on<UpdateMoodEntry>(_onUpdateMoodEntry);
    on<DeleteMoodEntry>(_onDeleteMoodEntry);
  }

  Future<void> _onLoadMoodEntries(
    LoadMoodEntries event,
    Emitter<MoodState> emit,
  ) async {
    emit(state.copyWith(status: MoodStatus.loading));
    try {
      final entries = await repository.getAllEntries();
      emit(state.copyWith(
        status: MoodStatus.success,
        entries: entries,
      ));
    } catch (e) {
      emit(state.copyWith(
        status: MoodStatus.failure,
        errorMessage: e.toString(),
      ));
    }
  }

  Future<void> _onLoadMoodEntriesByDateRange(
    LoadMoodEntriesByDateRange event,
    Emitter<MoodState> emit,
  ) async {
    emit(state.copyWith(status: MoodStatus.loading));
    try {
      final entries = await repository.getEntriesByDateRange(
        event.start,
        event.end,
      );
      emit(state.copyWith(
        status: MoodStatus.success,
        entries: entries,
      ));
    } catch (e) {
      emit(state.copyWith(
        status: MoodStatus.failure,
        errorMessage: e.toString(),
      ));
    }
  }

  Future<void> _onAddMoodEntry(
    AddMoodEntry event,
    Emitter<MoodState> emit,
  ) async {
    try {
      await repository.addEntry(event.entry);
      add(const LoadMoodEntries());
    } catch (e) {
      emit(state.copyWith(
        status: MoodStatus.failure,
        errorMessage: e.toString(),
      ));
    }
  }

  Future<void> _onUpdateMoodEntry(
    UpdateMoodEntry event,
    Emitter<MoodState> emit,
  ) async {
    try {
      await repository.updateEntry(event.entry);
      add(const LoadMoodEntries());
    } catch (e) {
      emit(state.copyWith(
        status: MoodStatus.failure,
        errorMessage: e.toString(),
      ));
    }
  }

  Future<void> _onDeleteMoodEntry(
    DeleteMoodEntry event,
    Emitter<MoodState> emit,
  ) async {
    try {
      await repository.deleteEntry(event.id);
      add(const LoadMoodEntries());
    } catch (e) {
      emit(state.copyWith(
        status: MoodStatus.failure,
        errorMessage: e.toString(),
      ));
    }
  }
}
