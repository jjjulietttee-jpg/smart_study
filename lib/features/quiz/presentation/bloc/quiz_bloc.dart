import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/get_questions.dart';
import '../../../profile/domain/repositories/stats_repository.dart';
import '../../../../core/services/lesson_progress_service.dart';
import '../../../../core/services/level_progress_service.dart';
import '../../../../core/services/logger_service.dart';
import 'quiz_event.dart';
import 'quiz_state.dart';

class QuizBloc extends Bloc<QuizEvent, QuizState> {
  final GetQuestions getQuestions;
  final StatsRepository? statsRepository;
  final LessonProgressService _progressService;
  final LevelProgressService _levelProgressService;

  QuizBloc({
    required this.getQuestions,
    this.statsRepository,
    required LessonProgressService progressService,
    required LevelProgressService levelProgressService,
  })  : _progressService = progressService,
        _levelProgressService = levelProgressService,
        super(const QuizState()) {
    on<StartQuiz>(_onStartQuiz);
    on<AnswerSelected>(_onAnswerSelected);
    on<NextQuestion>(_onNextQuestion);
    on<ResetQuiz>(_onResetQuiz);
  }

  Future<void> _saveProgress() async {
    if (state.subject != null && state.level != null && state.questions.isNotEmpty) {
      await _progressService.saveLastLesson(
        subject: state.subject!,
        level: state.level!,
        currentQuestionIndex: state.currentQuestionIndex,
        correctAnswers: state.correctAnswers,
        totalQuestions: state.totalQuestions,
        isCompleted: state.isQuizCompleted,
      );
    }
  }

  Future<void> _onStartQuiz(
    StartQuiz event,
    Emitter<QuizState> emit,
  ) async {
    emit(state.copyWith(isLoading: true, error: null, clearError: true));

    // Increment study session when starting a lesson (только если не режим повторения)
    if (!event.isReview && statsRepository != null) {
      try {
        await statsRepository!.incrementStudySession();
      } catch (e, stackTrace) {
        LoggerService.warning(
          'Failed to increment study session',
          e,
          stackTrace,
        );
      }
    }

    try {
      final questions = await getQuestions(event.subject, event.level, event.difficulty);
      
      // Проверяем есть ли сохраненный прогресс для этого предмета
      final savedProgress = await _progressService.getLastLesson();
      bool shouldResume = false;
      int resumeIndex = 0;
      int resumeCorrectAnswers = 0;
      
      if (savedProgress != null && 
          savedProgress.subject == event.subject &&
          savedProgress.level == event.level &&
          !savedProgress.isCompleted &&
          savedProgress.totalQuestions == questions.length) {
        shouldResume = true;
        resumeIndex = savedProgress.currentQuestionIndex;
        resumeCorrectAnswers = savedProgress.correctAnswers;
      }

      final finalState = state.copyWith(
        subject: event.subject,
        level: event.level,
        difficulty: event.difficulty,
        questions: questions,
        currentQuestionIndex: shouldResume && !event.isReview ? resumeIndex : 0,
        correctAnswers: shouldResume && !event.isReview ? resumeCorrectAnswers : 0,
        isLoading: false,
        isAnswered: false,
        isQuizCompleted: false,
        isReview: event.isReview,
        startTime: DateTime.now(),
        clearSelectedAnswer: true,
      );
      
      emit(finalState);
      
      // Сохраняем прогресс только если это не режим повторения
      if (!event.isReview) {
        await _progressService.saveLastLesson(
          subject: event.subject,
          level: event.level,
          currentQuestionIndex: shouldResume ? resumeIndex : 0,
          correctAnswers: shouldResume ? resumeCorrectAnswers : 0,
          totalQuestions: questions.length,
          isCompleted: false,
        );
      }
    } catch (e, stackTrace) {
      LoggerService.error('Failed to start quiz', e, stackTrace);
      emit(
        state.copyWith(
          isLoading: false,
          error: e.toString(),
        ),
      );
    }
  }

  Future<void> _onAnswerSelected(
    AnswerSelected event,
    Emitter<QuizState> emit,
  ) async {
    if (state.isAnswered || state.currentQuestion == null) {
      return;
    }

    final currentQuestion = state.currentQuestion!;
    final isCorrect = currentQuestion.isCorrectAnswer(event.answerIndex);
    final newCorrectAnswers = isCorrect
        ? state.correctAnswers + 1
        : state.correctAnswers;

    emit(
      state.copyWith(
        selectedAnswerIndex: event.answerIndex,
        isAnswered: true,
        correctAnswers: newCorrectAnswers,
      ),
    );
    
    // Сохраняем прогресс после ответа только если это не режим повторения
    if (!state.isReview) {
      try {
        await _saveProgress();
      } catch (e, stackTrace) {
        LoggerService.error('Failed to save progress after answer', e, stackTrace);
      }
    }
  }

  Future<void> _onNextQuestion(
    NextQuestion event,
    Emitter<QuizState> emit,
  ) async {
    if (!state.isAnswered) {
      return;
    }

    final nextIndex = state.currentQuestionIndex + 1;

    if (nextIndex >= state.totalQuestions) {
      // Обновляем статистику только если это не режим повторения
      if (!state.isReview && statsRepository != null && state.subject != null) {
        try {
          await statsRepository!.updateQuizResult(
            correctAnswers: state.correctAnswers,
            totalQuestions: state.totalQuestions,
            subject: state.subject!,
          );
        } catch (e, stackTrace) {
          LoggerService.warning(
            'Failed to update quiz result',
            e,
            stackTrace,
          );
        }
      }

      // Отмечаем уровень как пройденный только если это не режим повторения
      if (!state.isReview && 
          state.subject != null && 
          state.level != null && 
          state.difficulty != null) {
        try {
          await _levelProgressService.completeLevel(
            state.subject!,
            state.level!,
            state.difficulty!,
          );
        } catch (e, stackTrace) {
          LoggerService.warning(
            'Failed to complete level',
            e,
            stackTrace,
          );
        }
      }

      emit(
        state.copyWith(
          isQuizCompleted: true,
          clearSelectedAnswer: true,
        ),
      );
      
      // Очищаем сохраненный прогресс после завершения урока
      try {
        await _progressService.clearLastLesson();
      } catch (e, stackTrace) {
        LoggerService.error(
          'Failed to clear last lesson progress',
          e,
          stackTrace,
        );
      }
    } else {
      emit(
        state.copyWith(
          currentQuestionIndex: nextIndex,
          isAnswered: false,
          clearSelectedAnswer: true,
        ),
      );
      
             // Сохраняем прогресс при переходе к следующему вопросу только если это не режим повторения
             if (!state.isReview) {
               try {
                 await _saveProgress();
               } catch (e, stackTrace) {
                 LoggerService.error(
                   'Failed to save progress after next question',
                   e,
                   stackTrace,
                 );
               }
             }
    }
  }

  void _onResetQuiz(
    ResetQuiz event,
    Emitter<QuizState> emit,
  ) {
    emit(const QuizState());
  }
}

