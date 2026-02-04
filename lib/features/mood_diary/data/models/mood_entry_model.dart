import 'package:mood_log/features/mood_diary/domain/entities/mood_entry.dart';

class MoodEntryModel extends MoodEntry {
  const MoodEntryModel({
    required super.id,
    required super.dateTime,
    required super.emotion,
    required super.emotionTags,
    required super.stressLevel,
    required super.selfEsteem,
    super.notes,
  });

  factory MoodEntryModel.fromJson(Map<String, dynamic> json) {
    return MoodEntryModel(
      id: json['id'] as String,
      dateTime: DateTime.parse(json['dateTime'] as String),
      emotion: json['emotion'] as String,
      emotionTags: List<String>.from(json['emotionTags'] as List),
      stressLevel: (json['stressLevel'] as num).toDouble(),
      selfEsteem: (json['selfEsteem'] as num).toDouble(),
      notes: json['notes'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'dateTime': dateTime.toIso8601String(),
      'emotion': emotion,
      'emotionTags': emotionTags,
      'stressLevel': stressLevel,
      'selfEsteem': selfEsteem,
      'notes': notes,
    };
  }

  factory MoodEntryModel.fromEntity(MoodEntry entity) {
    return MoodEntryModel(
      id: entity.id,
      dateTime: entity.dateTime,
      emotion: entity.emotion,
      emotionTags: entity.emotionTags,
      stressLevel: entity.stressLevel,
      selfEsteem: entity.selfEsteem,
      notes: entity.notes,
    );
  }
}
