import 'package:equatable/equatable.dart';

class MoodEntry extends Equatable {
  final String id;
  final DateTime dateTime;
  final String emotion; // 'joy', 'fear', 'anger', 'sadness', 'calm'
  final List<String> emotionTags;
  final double stressLevel; // 0.0 - 1.0
  final double selfEsteem; // 0.0 - 1.0
  final String? notes;

  const MoodEntry({
    required this.id,
    required this.dateTime,
    required this.emotion,
    required this.emotionTags,
    required this.stressLevel,
    required this.selfEsteem,
    this.notes,
  });

  @override
  List<Object?> get props => [
    id,
    dateTime,
    emotion,
    emotionTags,
    stressLevel,
    selfEsteem,
    notes,
  ];

  MoodEntry copyWith({
    String? id,
    DateTime? dateTime,
    String? emotion,
    List<String>? emotionTags,
    double? stressLevel,
    double? selfEsteem,
    String? notes,
  }) {
    return MoodEntry(
      id: id ?? this.id,
      dateTime: dateTime ?? this.dateTime,
      emotion: emotion ?? this.emotion,
      emotionTags: emotionTags ?? this.emotionTags,
      stressLevel: stressLevel ?? this.stressLevel,
      selfEsteem: selfEsteem ?? this.selfEsteem,
      notes: notes ?? this.notes,
    );
  }
}
