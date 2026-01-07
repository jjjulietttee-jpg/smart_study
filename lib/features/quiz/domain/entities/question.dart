import 'package:equatable/equatable.dart';
import 'subject.dart';

class Question extends Equatable {
  final String id;
  final String text;
  final List<String> options;
  final int correctAnswerIndex;
  final SubjectType subject;

  const Question({
    required this.id,
    required this.text,
    required this.options,
    required this.correctAnswerIndex,
    required this.subject,
  });

  @override
  List<Object> get props => [id, text, options, correctAnswerIndex, subject];

  bool isCorrectAnswer(int answerIndex) {
    return answerIndex == correctAnswerIndex;
  }
}

