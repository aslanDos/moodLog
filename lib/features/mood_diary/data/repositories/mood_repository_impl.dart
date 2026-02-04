import '../../domain/entities/mood_entry.dart';
import '../../domain/repositories/mood_repository.dart';
import '../datasources/mood_local_datasource.dart';
import '../models/mood_entry_model.dart';

class MoodRepositoryImpl implements MoodRepository {
  final MoodLocalDataSource localDataSource;

  MoodRepositoryImpl({required this.localDataSource});

  @override
  Future<List<MoodEntry>> getAllEntries() async {
    return await localDataSource.getAllEntries();
  }

  @override
  Future<MoodEntry?> getEntryById(String id) async {
    return await localDataSource.getEntryById(id);
  }

  @override
  Future<List<MoodEntry>> getEntriesByDateRange(
    DateTime start,
    DateTime end,
  ) async {
    return await localDataSource.getEntriesByDateRange(start, end);
  }

  @override
  Future<void> addEntry(MoodEntry entry) async {
    final model = MoodEntryModel.fromEntity(entry);
    await localDataSource.addEntry(model);
  }

  @override
  Future<void> updateEntry(MoodEntry entry) async {
    final model = MoodEntryModel.fromEntity(entry);
    await localDataSource.updateEntry(model);
  }

  @override
  Future<void> deleteEntry(String id) async {
    await localDataSource.deleteEntry(id);
  }
}
