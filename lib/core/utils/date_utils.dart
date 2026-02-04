import '../../../features/mood_diary/domain/entities/mood_entry.dart';

class AppDateUtils {
  AppDateUtils._();

  static const monthNames = [
    'Январь',
    'Февраль',
    'Март',
    'Апрель',
    'Май',
    'Июнь',
    'Июль',
    'Август',
    'Сентябрь',
    'Октябрь',
    'Ноябрь',
    'Декабрь',
  ];

  static const weekDays = ['ПН', 'ВТ', 'СР', 'ЧТ', 'ПТ', 'СБ', 'ВС'];

  static int daysInMonth(int year, int month) =>
      DateTime(year, month + 1, 0).day;

  /// Monday-based weekday offset (0 = Mon, 6 = Sun).
  static int startWeekday(int year, int month) =>
      DateTime(year, month, 1).weekday - 1;

  /// Build a lookup: "year-month" → {days with entries}.
  static Map<String, Set<int>> buildEntryDaysCache(List<MoodEntry> entries) {
    final cache = <String, Set<int>>{};
    for (final entry in entries) {
      final key = '${entry.dateTime.year}-${entry.dateTime.month}';
      cache.putIfAbsent(key, () => {});
      cache[key]!.add(entry.dateTime.day);
    }
    return cache;
  }

  static Set<int> entryDaysFor(
    Map<String, Set<int>> cache,
    int year,
    int month,
  ) =>
      cache['$year-$month'] ?? {};
}
