import 'package:equatable/equatable.dart';
import '../../domain/entities/subject.dart';
import '../../domain/entities/difficulty.dart';

abstract class QuizEvent extends Equatable {
  const QuizEvent();

  @override
  List<Object?> get props => [];
}

class StartQuiz extends QuizEvent {
  final SubjectType subject;
  final int level;
  final DifficultyLevel difficulty;
  final bool isReview;

  const StartQuiz(
    this.subject,
    this.level,
    this.difficulty, {
    this.isReview = false,
  });

  const StartQuiz.withDefault(
    this.subject,
    this.level, {
    this.isReview = false,
  }) : difficulty = DifficultyLevel.medium;

  @override
  List<Object?> get props => [subject, level, difficulty, isReview];
}

class AnswerSelected extends QuizEvent {
  final int answerIndex;

  const AnswerSelected(this.answerIndex);

  @override
  List<Object?> get props => [answerIndex];
}

class NextQuestion extends QuizEvent {
  const NextQuestion();
}

class ResetQuiz extends QuizEvent {
  const ResetQuiz();
}

