import '../../../features/quiz/domain/entities/subject.dart';

class LastLessonProgress {
  final SubjectType subject;
  final int level;
  final int currentQuestionIndex;
  final int correctAnswers;
  final int totalQuestions;
  final bool isCompleted;

  const LastLessonProgress({
    required this.subject,
    this.level = 1,
    required this.currentQuestionIndex,
    required this.correctAnswers,
    required this.totalQuestions,
    required this.isCompleted,
  });
}

