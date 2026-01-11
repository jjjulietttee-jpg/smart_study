import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/navigation/data/constants/navigation_constants.dart';
import '../../../../core/services/lesson_progress_service.dart';
import '../../../../core/bloc/bloc_providers.dart' as bloc_providers;
import '../../../../core/shared/widgets/primary_button.dart';
import '../../data/constants/results_constants.dart';

class ResultsActions extends StatelessWidget {
  final String subject;
  final int? level;
  final Color color;
  final String? difficulty;
  final bool isReview;

  const ResultsActions({
    super.key,
    required this.subject,
    this.level,
    required this.color,
    this.difficulty,
    this.isReview = false,
  });

  Future<void> _handleTryAgain(BuildContext context) async {
    final progressService =
        bloc_providers.getIt<LessonProgressService>();
    await progressService.clearLastLesson();

    if (!context.mounted) return;

    if (level != null) {
      final params = <String>[];
      if (difficulty != null) params.add('difficulty=$difficulty');
      if (isReview) params.add('review=true');
      final queryParams = params.isNotEmpty ? '?${params.join('&')}' : '';
      context.go('${NavigationConstants.quiz}/$subject/$level$queryParams');
    } else {
      context.go('${NavigationConstants.levels}/$subject');
    }
  }

  void _handleNextAction(BuildContext context) {
    if (level == null) {
      // Если нет уровня, переход на экран выбора предметов
      context.go(NavigationConstants.home);
      return;
    }

    // Проверяем, является ли текущий уровень последним (5)
    const maxLevel = 5;
    final isLastLevel = level! >= maxLevel;

    if (isLastLevel) {
      // Последний уровень - переход на экран выбора предметов
    context.go(NavigationConstants.home);
    } else {
      // Не последний уровень - переход на следующий уровень того же предмета
      // Сохраняем сложность, если она была указана
      final nextLevel = level! + 1;
      final difficultyParam = difficulty != null ? '?difficulty=$difficulty' : '';
      context.go('${NavigationConstants.quiz}/$subject/$nextLevel$difficultyParam');
    }
  }

  @override
  Widget build(BuildContext context) {
    if (level == null) {
      // Если нет уровня, показываем только кнопку перехода на home
    return Column(
      children: [
        PrimaryButton(
          text: 'Try Again',
          backgroundColor: color,
          onPressed: () => _handleTryAgain(context),
        ),
        const SizedBox(height: ResultsConstants.buttonSpacing),
        PrimaryButton(
          text: 'Back to Subjects',
          backgroundColor: AppColors.greyMedium,
          textColor: AppColors.textPrimary,
            onPressed: () => context.go(NavigationConstants.home),
          ),
          const SizedBox(height: ResultsConstants.spacingBetweenElements),
        ],
      );
    }

    const maxLevel = 5;
    final isLastLevel = level! >= maxLevel;
    final buttonText = isLastLevel ? 'New Subject' : 'Next Level';

    return Column(
      children: [
        PrimaryButton(
          text: 'Try Again',
          backgroundColor: color,
          onPressed: () => _handleTryAgain(context),
        ),
        const SizedBox(height: ResultsConstants.buttonSpacing),
        PrimaryButton(
          text: buttonText,
          backgroundColor: color.withOpacity(0.8),
          onPressed: () => _handleNextAction(context),
        ),
        const SizedBox(height: ResultsConstants.spacingBetweenElements),
      ],
    );
  }
}


