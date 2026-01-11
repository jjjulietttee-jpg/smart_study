import 'package:equatable/equatable.dart';
import '../../domain/entities/question.dart';
import '../../domain/entities/subject.dart';
import '../../domain/entities/difficulty.dart';

class QuizState extends Equatable {
  final SubjectType? subject;
  final int? level;
  final DifficultyLevel? difficulty;
  final List<Question> questions;
  final int currentQuestionIndex;
  final int correctAnswers;
  final int? selectedAnswerIndex;
  final bool isAnswered;
  final bool isLoading;
  final bool isQuizCompleted;
  final bool isReview;
  final String? error;
  final DateTime? startTime;

  const QuizState({
    this.subject,
    this.level,
    this.difficulty,
    this.questions = const [],
    this.currentQuestionIndex = 0,
    this.correctAnswers = 0,
    this.selectedAnswerIndex,
    this.isAnswered = false,
    this.isLoading = false,
    this.isQuizCompleted = false,
    this.isReview = false,
    this.error,
    this.startTime,
  });

  Question? get currentQuestion {
    if (questions.isEmpty || currentQuestionIndex >= questions.length) {
      return null;
    }
    return questions[currentQuestionIndex];
  }

  int get totalQuestions => questions.length;
  int get currentQuestionNumber => currentQuestionIndex + 1;

  Duration? get elapsedTime {
    if (startTime == null) return null;
    return DateTime.now().difference(startTime!);
  }

  QuizState copyWith({
    SubjectType? subject,
    int? level,
    DifficultyLevel? difficulty,
    List<Question>? questions,
    int? currentQuestionIndex,
    int? correctAnswers,
    int? selectedAnswerIndex,
    bool? isAnswered,
    bool? isLoading,
    bool? isQuizCompleted,
    bool? isReview,
    String? error,
    DateTime? startTime,
    bool clearSelectedAnswer = false,
    bool clearError = false,
  }) {
    return QuizState(
      subject: subject ?? this.subject,
      level: level ?? this.level,
      difficulty: difficulty ?? this.difficulty,
      questions: questions ?? this.questions,
      currentQuestionIndex: currentQuestionIndex ?? this.currentQuestionIndex,
      correctAnswers: correctAnswers ?? this.correctAnswers,
      selectedAnswerIndex: clearSelectedAnswer
          ? null
          : (selectedAnswerIndex ?? this.selectedAnswerIndex),
      isAnswered: isAnswered ?? this.isAnswered,
      isLoading: isLoading ?? this.isLoading,
      isQuizCompleted: isQuizCompleted ?? this.isQuizCompleted,
      isReview: isReview ?? this.isReview,
      error: clearError ? null : (error ?? this.error),
      startTime: startTime ?? this.startTime,
    );
  }

  @override
  List<Object?> get props => [
    subject,
    level,
    difficulty,
    questions,
    currentQuestionIndex,
    correctAnswers,
    selectedAnswerIndex,
    isAnswered,
    isLoading,
    isQuizCompleted,
    isReview,
    error,
    startTime,
  ];
}
