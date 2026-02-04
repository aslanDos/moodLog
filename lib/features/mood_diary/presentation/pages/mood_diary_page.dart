import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/constants/app_sizes.dart';
import '../../domain/entities/mood_entry.dart';
import '../bloc/mood_bloc.dart';
import '../bloc/mood_event.dart';
import '../widgets/tab_toggle.dart';
import '../widgets/mood_selector.dart';
import '../widgets/emotion_tag_selector.dart';
import '../widgets/level_slider.dart';
import '../widgets/notes_field.dart';
import '../widgets/success_popup.dart';
import '../../../statistics/presentation/bloc/statistics_bloc.dart';
import '../../../statistics/presentation/bloc/statistics_event.dart';
import '../../../statistics/presentation/widgets/statistics_content.dart';

class MoodDiaryPage extends StatefulWidget {
  final DateTime? selectedDate;
  final MoodEntry? existingEntry;

  const MoodDiaryPage({super.key, this.selectedDate, this.existingEntry});

  @override
  State<MoodDiaryPage> createState() => _MoodDiaryPageState();
}

class _MoodDiaryPageState extends State<MoodDiaryPage> {
  int _selectedTabIndex = 0;
  String? _selectedMoodId;
  Set<String> _selectedTags = {};
  double _stressLevel = 0.5;
  double _selfEsteem = 0.5;
  final _notesController = TextEditingController();

  @override
  void initState() {
    super.initState();
    final existing = widget.existingEntry;
    if (existing != null) {
      _selectedMoodId = existing.emotion;
      _selectedTags = existing.emotionTags.toSet();
      _stressLevel = existing.stressLevel;
      _selfEsteem = existing.selfEsteem;
      _notesController.text = existing.notes ?? '';
    }
  }

  @override
  void dispose() {
    _notesController.dispose();
    super.dispose();
  }

  bool get _canSave => _selectedMoodId != null;

  String _formatDateTime() {
    final date = widget.selectedDate ?? DateTime.now();
    const months = [
      'января',
      'февраля',
      'марта',
      'апреля',
      'мая',
      'июня',
      'июля',
      'августа',
      'сентября',
      'октября',
      'ноября',
      'декабря',
    ];
    final day = date.day;
    final month = months[date.month - 1];
    final hour = date.hour.toString().padLeft(2, '0');
    final minute = date.minute.toString().padLeft(2, '0');
    return '$day $month $hour:$minute';
  }

  bool get _isOpenedFromCalendar =>
      widget.selectedDate != null || widget.existingEntry != null;

  void _onSave() {
    if (!_canSave) return;

    final existing = widget.existingEntry;
    final date = widget.selectedDate ?? DateTime.now();
    final entry = MoodEntry(
      id: existing?.id ?? DateTime.now().millisecondsSinceEpoch.toString(),
      dateTime: existing?.dateTime ?? date,
      emotion: _selectedMoodId!,
      emotionTags: _selectedTags.toList(),
      stressLevel: _stressLevel,
      selfEsteem: _selfEsteem,
      notes: _notesController.text.isEmpty ? null : _notesController.text,
    );

    if (existing != null) {
      context.read<MoodBloc>().add(UpdateMoodEntry(entry: entry));
    } else {
      context.read<MoodBloc>().add(AddMoodEntry(entry: entry));
    }

    if (_isOpenedFromCalendar) {
      SuccessPopup.show(
        context,
        onDismissed: () {
          if (mounted && context.canPop()) context.pop();
        },
      );
    } else {
      SuccessPopup.show(context);
      _resetFields();
    }
  }

  void _resetFields() {
    setState(() {
      _selectedMoodId = null;
      _selectedTags = {};
      _stressLevel = 0.5;
      _selfEsteem = 0.5;
      _notesController.clear();
    });
  }

  void _onMoodSelected(String moodId) {
    setState(() {
      if (_selectedMoodId != moodId) _selectedTags = {};
      _selectedMoodId = moodId;
    });
  }

  void _onTagToggled(String tag) {
    setState(() {
      if (_selectedTags.contains(tag)) {
        _selectedTags = Set.from(_selectedTags)..remove(tag);
      } else {
        _selectedTags = Set.from(_selectedTags)..add(tag);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: _buildAppBar(),
      body: Column(
        children: [
          const SizedBox(height: AppSpacing.l),
          Center(
            child: TabToggle(
              selectedIndex: _selectedTabIndex,
              onChanged: (index) {
                setState(() => _selectedTabIndex = index);
                if (index == 1) {
                  context.read<StatisticsBloc>().add(const LoadStatistics());
                }
              },
            ),
          ),
          const SizedBox(height: AppSpacing.l),
          Expanded(
            child: _selectedTabIndex == 0
                ? _buildDiaryContent()
                : const StatisticsContent(),
          ),
        ],
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      scrolledUnderElevation: 0,
      backgroundColor: AppColors.background,
      elevation: 0,
      centerTitle: true,
      title: Text(
        _formatDateTime(),
        style: GoogleFonts.nunito(
          fontSize: 18,
          fontWeight: FontWeight.w800,
          color: AppColors.gray2,
        ),
      ),
      actions: [
        IconButton(
          onPressed: () => context.push('/calendar'),
          icon: SvgPicture.asset(
            'assets/icons/calendar.svg',
            width: AppSizes.iconM,
            height: AppSizes.iconM,
            colorFilter: const ColorFilter.mode(
              AppColors.gray2,
              BlendMode.srcIn,
            ),
          ),
        ),
        const SizedBox(width: AppSpacing.md),
      ],
    );
  }

  Widget _buildDiaryContent() {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _sectionHeader('Что чувствуешь?'),
          const SizedBox(height: AppSpacing.m),
          MoodSelector(
            selectedMoodId: _selectedMoodId,
            onMoodSelected: _onMoodSelected,
          ),

          if (_selectedMoodId != null) ...[
            const SizedBox(height: AppSpacing.l),
            EmotionTagSelector(
              tags: MoodSelector.moodTags[_selectedMoodId!] ?? [],
              selectedTags: _selectedTags,
              onTagToggled: _onTagToggled,
            ),
          ],
          const SizedBox(height: AppSpacing.xxl),

          _sectionHeader('Уровень стресса'),
          const SizedBox(height: AppSpacing.md),
          LevelSlider(
            leftLabel: 'Низкий',
            rightLabel: 'Высокий',
            value: _stressLevel,
            onChanged: (v) => setState(() => _stressLevel = v),
          ),
          const SizedBox(height: AppSpacing.xxl),

          _sectionHeader('Самооценка'),
          const SizedBox(height: AppSpacing.md),
          LevelSlider(
            leftLabel: 'Неуверенность',
            rightLabel: 'Уверенность',
            value: _selfEsteem,
            onChanged: (v) => setState(() => _selfEsteem = v),
          ),
          const SizedBox(height: AppSpacing.xxl),

          _sectionHeader('Заметки'),
          const SizedBox(height: AppSpacing.md),
          NotesField(controller: _notesController),
          const SizedBox(height: AppSpacing.xxl),

          _buildSaveButton(),
          const SizedBox(height: AppSpacing.m),
        ],
      ),
    );
  }

  Widget _sectionHeader(String title) {
    return Text(
      title,
      style: GoogleFonts.nunito(
        fontSize: 16,
        fontWeight: FontWeight.w800,
        color: AppColors.primaryText,
      ),
    );
  }

  Widget _buildSaveButton() {
    return Padding(
      padding: const EdgeInsets.all(AppSpacing.m),
      child: SizedBox(
        width: double.infinity,
        height: AppSizes.buttonHeight,
        child: ElevatedButton(
          onPressed: _canSave ? _onSave : null,
          style: ElevatedButton.styleFrom(
            backgroundColor: _canSave ? AppColors.primary : AppColors.gray4,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppSizes.radiusRound),
            ),
          ),
          child: Text(
            'Сохранить',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: _canSave ? AppColors.white : AppColors.gray2,
            ),
          ),
        ),
      ),
    );
  }
}
