import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';

class MoodItem {
  final String id;
  final String label;
  final String assetPath;

  const MoodItem({
    required this.id,
    required this.label,
    required this.assetPath,
  });
}

class MoodSelector extends StatelessWidget {
  final String? selectedMoodId;
  final ValueChanged<String> onMoodSelected;

  const MoodSelector({
    super.key,
    this.selectedMoodId,
    required this.onMoodSelected,
  });

  static const List<MoodItem> moods = [
    MoodItem(id: 'joy', label: 'Радость', assetPath: 'assets/emotions/png/joy.png'),
    MoodItem(id: 'fear', label: 'Страх', assetPath: 'assets/emotions/png/fear.png'),
    MoodItem(id: 'mad', label: 'Бешенство', assetPath: 'assets/emotions/png/mad.png'),
    MoodItem(id: 'sad', label: 'Грусть', assetPath: 'assets/emotions/png/sad.png'),
    MoodItem(id: 'calm', label: 'Спокойствие', assetPath: 'assets/emotions/png/calm.png'),
    MoodItem(id: 'power', label: 'Сила', assetPath: 'assets/emotions/png/power.png'),
  ];

  static const Map<String, List<String>> moodTags = {
    'joy': [
      'Возбуждение', 'Восторг', 'Игривость', 'Наслаждение', 'Очарование',
      'Осознанность', 'Смелость', 'Удовольствие', 'Чувственность', 'Энергичность',
    ],
    'fear': [
      'Тревога', 'Беспокойство', 'Паника', 'Нервозность', 'Неуверенность',
      'Ужас', 'Растерянность', 'Опасение', 'Смятение', 'Напряжение',
    ],
    'mad': [
      'Раздражение', 'Злость', 'Ярость', 'Обида', 'Ненависть',
      'Агрессия', 'Досада', 'Гнев', 'Возмущение', 'Презрение',
    ],
    'sad': [
      'Тоска', 'Одиночество', 'Разочарование', 'Печаль', 'Уныние',
      'Подавленность', 'Безнадёжность', 'Меланхолия', 'Скорбь', 'Отчаяние',
    ],
    'calm': [
      'Умиротворение', 'Гармония', 'Безмятежность', 'Расслабленность', 'Удовлетворение',
      'Принятие', 'Благодарность', 'Равновесие', 'Терпение', 'Лёгкость',
    ],
    'power': [
      'Уверенность', 'Решимость', 'Вдохновение', 'Мотивация', 'Гордость',
      'Контроль', 'Амбициозность', 'Стойкость', 'Целеустремлённость', 'Независимость',
    ],
  };

  static const _cardShadow = BoxShadow(
    color: Color(0x1CB6A1C0),
    offset: Offset(2, 4),
    blurRadius: 10,
  );

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 120,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: moods.length,
        separatorBuilder: (_, _) => const SizedBox(width: 12),
        itemBuilder: (_, index) => _MoodCard(
          mood: moods[index],
          isSelected: selectedMoodId == moods[index].id,
          onTap: () => onMoodSelected(moods[index].id),
        ),
      ),
    );
  }
}

class _MoodCard extends StatelessWidget {
  final MoodItem mood;
  final bool isSelected;
  final VoidCallback onTap;

  const _MoodCard({
    required this.mood,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: 80,
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(80),
          border: Border.all(
            color: isSelected ? AppColors.primary : Colors.transparent,
            width: isSelected ? 2 : 0,
          ),
          boxShadow: const [MoodSelector._cardShadow],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(mood.assetPath, width: 53, height: 50, fit: BoxFit.contain),
            const SizedBox(height: AppSpacing.s),
            Text(
              mood.label,
              style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.normal,
                color: AppColors.primaryText,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
