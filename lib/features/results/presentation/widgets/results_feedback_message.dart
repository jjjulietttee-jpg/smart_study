import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_fonts.dart';
import '../../data/constants/results_constants.dart';

class ResultsFeedbackMessage extends StatelessWidget {
  final String feedback;
  final bool isSuccess;
  final Color color;

  const ResultsFeedbackMessage({
    super.key,
    required this.feedback,
    required this.isSuccess,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: ResultsConstants.feedbackHorizontalPadding,
        vertical: ResultsConstants.feedbackVerticalPadding,
      ),
      decoration: BoxDecoration(
        color: isSuccess
            ? AppColors.successGreenAccent
            : AppColors.greyLight,
        borderRadius: BorderRadius.circular(
          ResultsConstants.feedbackBorderRadius,
        ),
      ),
      child: Text(
        feedback,
        style: AppFonts.titleLarge.copyWith(
          color: isSuccess
              ? AppColors.successGreen
              : AppColors.textPrimary,
        ),
        textAlign: TextAlign.center,
        overflow: TextOverflow.visible,
      ),
    );
  }
}


