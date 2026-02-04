import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../features/calendar/presentation/bloc/calendar_bloc.dart';
import '../../features/mood_diary/data/datasources/mood_local_datasource.dart';
import '../../features/mood_diary/data/repositories/mood_repository_impl.dart';
import '../../features/mood_diary/domain/repositories/mood_repository.dart';
import '../../features/mood_diary/presentation/bloc/mood_bloc.dart';
import '../../features/statistics/presentation/bloc/statistics_bloc.dart';

final sl = GetIt.instance;

Future<void> initializeDependencies() async {
  // External
  final prefs = await SharedPreferences.getInstance();
  sl.registerLazySingleton<SharedPreferences>(() => prefs);

  // BLoCs
  sl.registerFactory<MoodBloc>(
    () => MoodBloc(repository: sl()),
  );

  sl.registerFactory<CalendarBloc>(() {
    final now = DateTime.now();
    return CalendarBloc(todayYear: now.year, todayMonth: now.month);
  });

  sl.registerFactory<StatisticsBloc>(
    () => StatisticsBloc(repository: sl()),
  );

  // Repositories
  sl.registerLazySingleton<MoodRepository>(
    () => MoodRepositoryImpl(localDataSource: sl()),
  );

  // Data Sources
  sl.registerLazySingleton<MoodLocalDataSource>(
    () => MoodLocalDataSourceImpl(prefs: sl()),
  );
}
