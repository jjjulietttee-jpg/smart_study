import 'package:equatable/equatable.dart';
import 'subject.dart';
import 'difficulty.dart';

class Question extends Equatable {
  final String id;
  final String text;
  final List<String> options;
  final int correctAnswerIndex;
  final SubjectType subject;
  final int level;
  final DifficultyLevel difficulty;

  const Question({
    required this.id,
    required this.text,
    required this.options,
    required this.correctAnswerIndex,
    required this.subject,
    this.level = 1,
    this.difficulty = DifficultyLevel.medium,
  });

  @override
  List<Object> get props => [
        id,
        text,
        options,
        correctAnswerIndex,
        subject,
        level,
        difficulty,
      ];

  bool isCorrectAnswer(int answerIndex) {
    return answerIndex == correctAnswerIndex;
  }
}

