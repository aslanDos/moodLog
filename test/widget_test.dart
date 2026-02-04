import 'package:flutter_test/flutter_test.dart';
import 'package:mood_log/core/di/injection_container.dart';
import 'package:mood_log/main.dart';

void main() {
  setUpAll(() async {
    await initializeDependencies();
  });

  testWidgets('App renders mood diary page with all sections', (WidgetTester tester) async {
    await tester.pumpWidget(const MoodLogApp());
    await tester.pumpAndSettle();

    // Check tab toggle
    expect(find.text('Дневник настроения'), findsOneWidget);
    expect(find.text('Статистика'), findsOneWidget);

    // Check mood section
    expect(find.text('Что чувствуешь?'), findsOneWidget);

    // Check sliders
    expect(find.text('Уровень стресса'), findsOneWidget);
    expect(find.text('Самооценка'), findsOneWidget);

    // Check notes section
    expect(find.text('Заметки'), findsOneWidget);

    // Check save button
    expect(find.text('Сохранить'), findsOneWidget);
  });
}
