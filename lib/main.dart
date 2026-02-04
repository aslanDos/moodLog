import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'core/di/injection_container.dart';
import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';
import 'features/calendar/presentation/bloc/calendar_bloc.dart';
import 'features/mood_diary/presentation/bloc/mood_bloc.dart';
import 'features/mood_diary/presentation/bloc/mood_event.dart';
import 'features/statistics/presentation/bloc/statistics_bloc.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDependencies();
  runApp(const MoodLogApp());
}

class MoodLogApp extends StatelessWidget {
  const MoodLogApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<MoodBloc>(
          create: (_) => sl<MoodBloc>()..add(const LoadMoodEntries()),
        ),
        BlocProvider<CalendarBloc>(
          create: (_) => sl<CalendarBloc>(),
        ),
        BlocProvider<StatisticsBloc>(
          create: (_) => sl<StatisticsBloc>(),
        ),
      ],
      child: MaterialApp.router(
        title: 'Mood Log',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        routerConfig: AppRouter.router,
      ),
    );
  }
}
