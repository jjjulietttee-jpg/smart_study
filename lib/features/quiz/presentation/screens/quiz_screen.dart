import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_fonts.dart';
import '../../../../core/navigation/data/constants/navigation_constants.dart';
import '../../../../core/shared/widgets/primary_button.dart';
import '../../domain/entities/subject.dart';
import '../../domain/entities/difficulty.dart';
import '../../data/utils/subject_utils.dart';
import '../../data/constants/quiz_constants.dart';
import '../bloc/quiz_bloc.dart';
import '../bloc/quiz_event.dart';
import '../bloc/quiz_state.dart';
import '../widgets/question_card.dart';
import '../widgets/answer_option.dart';
import '../widgets/lesson_header.dart';
import '../../../profile/presentation/cubit/profile_cubit.dart';

class QuizScreen extends StatelessWidget {
  final String subject;
  final int level;
  final String? difficultyParam;
  final bool isReview;

  const QuizScreen({
    super.key,
    required this.subject,
    required this.level,
    this.difficultyParam,
    this.isReview = false,
  });

  DifficultyLevel _parseDifficulty(String? difficultyParam) {
    if (difficultyParam == null) return DifficultyLevel.medium;
    switch (difficultyParam.toLowerCase()) {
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

  @override
  Widget build(BuildContext context) {
    final subjectType = SubjectUtils.parseSubject(subject);
    final difficulty = _parseDifficulty(difficultyParam);
    final quizBloc = context.read<QuizBloc>();

    return BlocProvider.value(
      value: quizBloc,
      child: _QuizView(
        subjectType: subjectType,
        level: level,
        difficulty: difficulty,
        isReview: isReview,
      ),
    );
  }
}

class _QuizView extends StatefulWidget {
  final SubjectType subjectType;
  final int level;
  final DifficultyLevel difficulty;
  final bool isReview;

  const _QuizView({
    required this.subjectType,
    required this.level,
    required this.difficulty,
    this.isReview = false,
  });

  @override
  State<_QuizView> createState() => _QuizViewState();
}

class _QuizViewState extends State<_QuizView> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final quizBloc = context.read<QuizBloc>();
      final currentState = quizBloc.state;
      
      // Если состояние завершено, сначала сбрасываем его
      // Это предотвратит автоматическое открытие ResultsScreen
      if (currentState.isQuizCompleted) {
        quizBloc.add(const ResetQuiz());
      }
      
      // Затем запускаем новый урок
      quizBloc.add(StartQuiz(
        widget.subjectType,
        widget.level,
        widget.difficulty,
        isReview: widget.isReview,
      ));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBg,
      body: BlocConsumer<QuizBloc, QuizState>(
        listener: (context, state) {
          if (state.isQuizCompleted) {
            final score = state.correctAnswers;
            final total = state.totalQuestions;
            final difficulty = state.difficulty?.name;
            final elapsedTime = state.elapsedTime;
            // Обновляем статистику сразу после завершения квиза
            try {
              context.read<ProfileCubit>().refreshStats();
            } catch (_) {
              // Ignore if ProfileCubit not available
            }
            final timeMs = elapsedTime?.inMilliseconds ?? 0;
            final difficultyParam = difficulty != null ? '&difficulty=$difficulty' : '';
            final levelParam = state.level != null ? '&level=${state.level}' : '';
            final reviewParam = state.isReview ? '&review=true' : '';
            context.push(
              '${NavigationConstants.results}?score=$score&total=$total&subject=${state.subject?.name ?? "math"}$levelParam$difficultyParam$reviewParam&timeMs=$timeMs',
            );
          } else if (state.error != null) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.error!)));
          }
        },
        builder: (context, state) {
          if (state.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state.error != null) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Error: ${state.error}',
                    style: const TextStyle(color: AppColors.errorRed),
                  ),
                  const SizedBox(height: 16),
                  PrimaryButton(
                    text: 'Try Again',
                    onPressed: () {
                      if (state.subject != null && state.level != null && state.difficulty != null) {
                        context.read<QuizBloc>().add(
                          StartQuiz(
                            state.subject!,
                            state.level!,
                            state.difficulty!,
                            isReview: state.isReview,
                          ),
                        );
                      } else if (state.subject != null && state.level != null) {
                        context.read<QuizBloc>().add(
                          StartQuiz(
                            state.subject!,
                            state.level!,
                            DifficultyLevel.medium,
                            isReview: state.isReview,
                          ),
                        );
                      }
                    },
                  ),
                ],
              ),
            );
          }

          final question = state.currentQuestion;
          if (question == null) {
            return const Center(child: Text('No questions available'));
          }

          final progress = state.currentQuestionNumber / state.totalQuestions;
          final subjectColor = SubjectUtils.getSubjectColor(question.subject);

          return Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  AppColors.scaffoldBgGradientStart,
                  AppColors.scaffoldBgGradientEnd,
                ],
              ),
            ),
            child: SafeArea(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      IconButton(
                        icon: const Icon(
                          Icons.arrow_back,
                          color: AppColors.textPrimary,
                        ),
                        onPressed: () {
                          if (context.canPop()) {
                            context.pop();
                          } else {
                            context.go(NavigationConstants.home);
                          }
                        },
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                        margin: EdgeInsets.only(
                          right: QuizConstants.horizontalPadding,
                        ),
                        decoration: BoxDecoration(
                          color: subjectColor.withOpacity(0.15),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          'Question ${state.currentQuestionNumber} / ${state.totalQuestions}',
                          style: AppFonts.labelLarge.copyWith(
                            color: subjectColor,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  LessonHeader(
                    subject: question.subject,
                    lessonTitle:
                        'Basic ${SubjectUtils.getSubjectName(question.subject)}',
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: QuizConstants.horizontalPadding,
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(
                        QuizConstants.progressBarBorderRadius,
                      ),
                      child: LinearProgressIndicator(
                        value: progress,
                        minHeight: QuizConstants.progressBarHeight,
                        backgroundColor: AppColors.greyMedium,
                        valueColor: AlwaysStoppedAnimation<Color>(subjectColor),
                      ),
                    ),
                  ),
                  const SizedBox(height: QuizConstants.spacingAfterProgress),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: QuizConstants.horizontalPadding,
                      ),
                      child: SingleChildScrollView(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            QuestionCard(
                              question: question,
                              questionNumber: state.currentQuestionNumber,
                              totalQuestions: state.totalQuestions,
                            ),
                            const SizedBox(
                              height: QuizConstants.spacingAfterQuestionCard,
                            ),
                            ...question.options.asMap().entries.map((entry) {
                              final index = entry.key;
                              return Padding(
                                padding: EdgeInsets.only(
                                  bottom: index < question.options.length - 1
                                      ? QuizConstants.spacingBetweenAnswers
                                      : 0,
                                ),
                                child: AnswerOption(
                                  text: entry.value,
                                  state: _getAnswerState(
                                    state,
                                    index,
                                    question,
                                  ),
                                  onTap: state.isAnswered
                                      ? null
                                      : () {
                                          context.read<QuizBloc>().add(
                                            AnswerSelected(index),
                                          );
                                        },
                                ),
                              );
                            }),
                            if (state.isAnswered) ...[
                              const SizedBox(
                                height: QuizConstants.spacingBeforeButton,
                              ),
                              PrimaryButton(
                                text:
                                    state.currentQuestionIndex <
                                        state.totalQuestions - 1
                                    ? 'Next Question'
                                    : 'View Results',
                                backgroundColor: subjectColor,
                                onPressed: () {
                                  context.read<QuizBloc>().add(
                                    const NextQuestion(),
                                  );
                                },
                              ),
                            ],
                            const SizedBox(height: QuizConstants.bottomPadding),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  AnswerState _getAnswerState(QuizState state, int index, question) {
    if (!state.isAnswered) {
      if (state.selectedAnswerIndex == index) {
        return AnswerState.selected;
      }
      return AnswerState.normal;
    }

    if (index == question.correctAnswerIndex) {
      return AnswerState.correct;
    }

    if (state.selectedAnswerIndex == index &&
        index != question.correctAnswerIndex) {
      return AnswerState.incorrect;
    }

    return AnswerState.normal;
  }
}
