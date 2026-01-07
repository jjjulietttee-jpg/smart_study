import 'package:equatable/equatable.dart';
import '../../domain/entities/subject.dart';

abstract class QuizEvent extends Equatable {
  const QuizEvent();

  @override
  List<Object?> get props => [];
}

class StartQuiz extends QuizEvent {
  final SubjectType subject;

  const StartQuiz(this.subject);

  @override
  List<Object?> get props => [subject];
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

