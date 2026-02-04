import '../entities/mood_entry.dart';

abstract class MoodRepository {
  Future<List<MoodEntry>> getAllEntries();
  Future<MoodEntry?> getEntryById(String id);
  Future<List<MoodEntry>> getEntriesByDateRange(DateTime start, DateTime end);
  Future<void> addEntry(MoodEntry entry);
  Future<void> updateEntry(MoodEntry entry);
  Future<void> deleteEntry(String id);
}
