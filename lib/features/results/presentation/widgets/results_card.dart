import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_fonts.dart';
import '../../data/constants/results_constants.dart';
import 'results_icon.dart';
import 'results_progress_indicator.dart';
import 'results_feedback_message.dart';

class ResultsCard extends StatelessWidget {
  final int score;
  final int total;
  final int percentage;
  final Color color;
  final String feedback;
  final bool isSuccess;

  const ResultsCard({
    super.key,
    required this.score,
    required this.total,
    required this.percentage,
    required this.color,
    required this.feedback,
    required this.isSuccess,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(ResultsConstants.cardPadding),
      decoration: BoxDecoration(
        color: AppColors.cardBg,
        borderRadius: BorderRadius.circular(
          ResultsConstants.cardBorderRadius,
        ),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            color.withOpacity(ResultsConstants.cardGradientOpacity1),
            color.withOpacity(ResultsConstants.cardGradientOpacity2),
            AppColors.cardBg,
          ],
        ),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.3),
            blurRadius: ResultsConstants.cardShadowBlurRadius,
            offset: Offset(0, ResultsConstants.cardShadowOffsetY),
          ),
        ],
      ),
      child: Column(
        children: [
          ResultsIcon(
            isSuccess: isSuccess,
            color: color,
          ),
          const SizedBox(
            height: ResultsConstants.spacingBetweenElements,
          ),
          Text(
            'Quiz Complete!',
            style: AppFonts.displayMedium.copyWith(
              color: AppColors.textPrimary,
              letterSpacing: -0.5,
            ),
          ),
          const SizedBox(
            height: ResultsConstants.spacingBetweenElements,
          ),
          ResultsProgressIndicator(
            score: score,
            total: total,
            percentage: percentage,
            color: color,
          ),
          const SizedBox(
            height: ResultsConstants.spacingBetweenElements,
          ),
          ResultsFeedbackMessage(
            feedback: feedback,
            isSuccess: isSuccess,
            color: color,
          ),
        ],
      ),
    );
  }
}


