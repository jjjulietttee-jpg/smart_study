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
  final Color color;

  const ResultsActions({
    super.key,
    required this.subject,
    required this.color,
  });

  Future<void> _handleTryAgain(BuildContext context) async {
    final progressService =
        bloc_providers.getIt<LessonProgressService>();
    await progressService.clearLastLesson();

    if (!context.mounted) return;

    context.go('${NavigationConstants.quiz}/$subject');
  }

  void _handleBackToSubjects(BuildContext context) {
    context.go(NavigationConstants.home);
  }

  @override
  Widget build(BuildContext context) {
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
          onPressed: () => _handleBackToSubjects(context),
        ),
        const SizedBox(height: ResultsConstants.spacingBetweenElements),
      ],
    );
  }
}


