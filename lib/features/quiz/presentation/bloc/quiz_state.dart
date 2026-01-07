import 'package:equatable/equatable.dart';
import '../../domain/entities/question.dart';
import '../../domain/entities/subject.dart';

class QuizState extends Equatable {
  final SubjectType? subject;
  final List<Question> questions;
  final int currentQuestionIndex;
  final int correctAnswers;
  final int? selectedAnswerIndex;
  final bool isAnswered;
  final bool isLoading;
  final bool isQuizCompleted;
  final String? error;

  const QuizState({
    this.subject,
    this.questions = const [],
    this.currentQuestionIndex = 0,
    this.correctAnswers = 0,
    this.selectedAnswerIndex,
    this.isAnswered = false,
    this.isLoading = false,
    this.isQuizCompleted = false,
    this.error,
  });

  Question? get currentQuestion {
    if (questions.isEmpty || currentQuestionIndex >= questions.length) {
      return null;
    }
    return questions[currentQuestionIndex];
  }

  int get totalQuestions => questions.length;
  int get currentQuestionNumber => currentQuestionIndex + 1;

  QuizState copyWith({
    SubjectType? subject,
    List<Question>? questions,
    int? currentQuestionIndex,
    int? correctAnswers,
    int? selectedAnswerIndex,
    bool? isAnswered,
    bool? isLoading,
    bool? isQuizCompleted,
    String? error,
    bool clearSelectedAnswer = false,
    bool clearError = false,
  }) {
    return QuizState(
      subject: subject ?? this.subject,
      questions: questions ?? this.questions,
      currentQuestionIndex: currentQuestionIndex ?? this.currentQuestionIndex,
      correctAnswers: correctAnswers ?? this.correctAnswers,
      selectedAnswerIndex: clearSelectedAnswer
          ? null
          : (selectedAnswerIndex ?? this.selectedAnswerIndex),
      isAnswered: isAnswered ?? this.isAnswered,
      isLoading: isLoading ?? this.isLoading,
      isQuizCompleted: isQuizCompleted ?? this.isQuizCompleted,
      error: clearError ? null : (error ?? this.error),
    );
  }

  @override
  List<Object?> get props => [
    subject,
    questions,
    currentQuestionIndex,
    correctAnswers,
    selectedAnswerIndex,
    isAnswered,
    isLoading,
    isQuizCompleted,
    error,
  ];
}
