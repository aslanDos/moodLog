import 'dart:convert';

import 'package:mood_log/features/mood_diary/data/models/mood_entry_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

abstract class MoodLocalDataSource {
  Future<List<MoodEntryModel>> getAllEntries();
  Future<MoodEntryModel?> getEntryById(String id);
  Future<List<MoodEntryModel>> getEntriesByDateRange(
    DateTime start,
    DateTime end,
  );
  Future<void> addEntry(MoodEntryModel entry);
  Future<void> updateEntry(MoodEntryModel entry);
  Future<void> deleteEntry(String id);
}

class MoodLocalDataSourceImpl implements MoodLocalDataSource {
  static const _storageKey = 'mood_entries';
  final SharedPreferences _prefs;

  MoodLocalDataSourceImpl({required SharedPreferences prefs}) : _prefs = prefs;

  List<MoodEntryModel> _readAll() {
    final jsonString = _prefs.getString(_storageKey);
    if (jsonString == null) return [];
    final List<dynamic> jsonList = json.decode(jsonString) as List<dynamic>;
    return jsonList
        .map((e) => MoodEntryModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  Future<void> _writeAll(List<MoodEntryModel> entries) async {
    final jsonList = entries.map((e) => e.toJson()).toList();
    await _prefs.setString(_storageKey, json.encode(jsonList));
  }

  @override
  Future<List<MoodEntryModel>> getAllEntries() async {
    return _readAll();
  }

  @override
  Future<MoodEntryModel?> getEntryById(String id) async {
    final entries = _readAll();
    try {
      return entries.firstWhere((entry) => entry.id == id);
    } catch (_) {
      return null;
    }
  }

  @override
  Future<List<MoodEntryModel>> getEntriesByDateRange(
    DateTime start,
    DateTime end,
  ) async {
    return _readAll()
        .where(
          (entry) =>
              entry.dateTime.isAfter(start) && entry.dateTime.isBefore(end),
        )
        .toList();
  }

  @override
  Future<void> addEntry(MoodEntryModel entry) async {
    final entries = _readAll();
    entries.add(entry);
    await _writeAll(entries);
  }

  @override
  Future<void> updateEntry(MoodEntryModel entry) async {
    final entries = _readAll();
    final index = entries.indexWhere((e) => e.id == entry.id);
    if (index != -1) {
      entries[index] = entry;
      await _writeAll(entries);
    }
  }

  @override
  Future<void> deleteEntry(String id) async {
    final entries = _readAll();
    entries.removeWhere((entry) => entry.id == id);
    await _writeAll(entries);
  }
}
