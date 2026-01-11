import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_fonts.dart';
import '../../data/constants/results_constants.dart';
import '../../data/utils/results_utils.dart';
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
  final String? subject;
  final int? level;

  const ResultsCard({
    super.key,
    required this.score,
    required this.total,
    required this.percentage,
    required this.color,
    required this.feedback,
    required this.isSuccess,
    this.subject,
    this.level,
  });

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final isSmallScreen = screenHeight < 700;
    final cardPadding = isSmallScreen
        ? ResultsConstants.cardPadding * 0.7
        : ResultsConstants.cardPadding;

    return Container(
      padding: EdgeInsets.all(cardPadding),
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
        mainAxisSize: MainAxisSize.min,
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
            textAlign: TextAlign.center,
          ),
          if (subject != null || level != null) ...[
            const SizedBox(height: 8),
            Text(
              _buildLevelInfo(),
              style: AppFonts.bodyLarge.copyWith(
                color: AppColors.textSecondary,
                fontWeight: FontWeight.w500,
              ),
              textAlign: TextAlign.center,
            ),
          ],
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

  String _buildLevelInfo() {
    if (subject == null && level == null) return '';
    
    final subjectName = subject != null 
        ? ResultsUtils.getSubjectDisplayName(subject!) 
        : null;
    
    if (subjectName != null && level != null) {
      return '$subjectName • Level $level';
    } else if (subjectName != null) {
      return subjectName;
    } else if (level != null) {
      return 'Level $level';
    }
    
    return '';
  }
}


