import '../../domain/entities/question.dart';
import '../../domain/entities/subject.dart';
import '../../domain/entities/difficulty.dart';

class QuestionDto {
  final String id;
  final String text;
  final List<String> options;
  final int correctAnswerIndex;
  final String subject;
  final int level;
  final String difficulty;

  const QuestionDto({
    required this.id,
    required this.text,
    required this.options,
    required this.correctAnswerIndex,
    required this.subject,
    this.level = 1,
    this.difficulty = 'medium',
  });

  Question toEntity() {
    return Question(
      id: id,
      text: text,
      options: options,
      correctAnswerIndex: correctAnswerIndex,
      subject: _parseSubject(subject),
      level: level,
      difficulty: _parseDifficulty(difficulty),
    );
  }

  SubjectType _parseSubject(String subject) {
    switch (subject.toLowerCase()) {
      case 'math':
        return SubjectType.math;
      case 'physics':
        return SubjectType.physics;
      case 'chemistry':
        return SubjectType.chemistry;
      case 'biology':
        return SubjectType.biology;
      case 'geography':
        return SubjectType.geography;
      default:
        return SubjectType.math;
    }
  }

  DifficultyLevel _parseDifficulty(String difficulty) {
    switch (difficulty.toLowerCase()) {
      case 'easy':
        return DifficultyLevel.easy;
      case 'medium':
        return DifficultyLevel.medium;
      case 'hard':
        return DifficultyLevel.hard;
      default:
        return DifficultyLevel.medium;
    }
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'text': text,
      'options': options,
      'correctAnswerIndex': correctAnswerIndex,
      'subject': subject,
      'level': level,
      'difficulty': difficulty,
    };
  }

  factory QuestionDto.fromJson(Map<String, dynamic> json) {
    return QuestionDto(
      id: json['id'] as String,
      text: json['text'] as String,
      options: (json['options'] as List).cast<String>(),
      correctAnswerIndex: json['correctAnswerIndex'] as int,
      subject: json['subject'] as String,
      level: json['level'] as int? ?? 1,
      difficulty: json['difficulty'] as String? ?? 'medium',
    );
  }
}
