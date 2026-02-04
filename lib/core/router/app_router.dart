import 'package:go_router/go_router.dart';
import 'package:mood_log/core/constants/app_routes.dart';

import '../../features/mood_diary/domain/entities/mood_entry.dart';
import '../../features/mood_diary/presentation/pages/mood_diary_page.dart';
import '../../features/calendar/presentation/pages/calendar_page.dart';
import '../../features/statistics/presentation/pages/statistics_page.dart';

class AppRouter {
  AppRouter._();

  static final GoRouter router = GoRouter(
    initialLocation: AppRoutes.moodDiary,
    routes: [
      GoRoute(
        path: AppRoutes.moodDiary,
        name: 'mood_diary',
        builder: (context, state) => const MoodDiaryPage(),
      ),
      GoRoute(
        path: AppRoutes.moodDiaryDate,
        name: 'mood_diary_date',
        builder: (context, state) {
          final extra = state.extra;
          DateTime? date;
          MoodEntry? existingEntry;
          if (extra is Map<String, dynamic>) {
            date = extra['date'] as DateTime?;
            existingEntry = extra['entry'] as MoodEntry?;
          } else if (extra is DateTime) {
            date = extra;
          }
          return MoodDiaryPage(
            selectedDate: date,
            existingEntry: existingEntry,
          );
        },
      ),
      GoRoute(
        path: AppRoutes.calendar,
        name: 'calendar',
        builder: (context, state) => const CalendarPage(),
      ),
      GoRoute(
        path: AppRoutes.statistics,
        name: 'statistics',
        builder: (context, state) => const StatisticsPage(),
      ),
    ],
  );
}
