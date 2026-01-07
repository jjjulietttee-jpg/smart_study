import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_fonts.dart';
import '../../domain/entities/question.dart';
import '../../data/utils/subject_utils.dart';
import '../../data/constants/quiz_constants.dart';

class QuestionCard extends StatelessWidget {
  final Question question;
  final int questionNumber;
  final int totalQuestions;

  const QuestionCard({
    super.key,
    required this.question,
    required this.questionNumber,
    required this.totalQuestions,
  });

  @override
  Widget build(BuildContext context) {
    final accentColor = SubjectUtils.getSubjectColor(question.subject);
    final progress = questionNumber / totalQuestions;
    final cardBorderRadius = QuizConstants.questionCardPadding;

    return Card(
      elevation: 8,
      shadowColor: accentColor.withOpacity(0.3),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(cardBorderRadius),
      ),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(cardBorderRadius),
          color: AppColors.cardBg,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 4,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(cardBorderRadius),
                  topRight: Radius.circular(cardBorderRadius),
                ),
                gradient: LinearGradient(
                  colors: [accentColor, accentColor.withOpacity(0.6)],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(QuizConstants.questionCardPadding),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: QuizConstants.badgePadding,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: accentColor.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(
                            QuizConstants.badgeBorderRadius,
                          ),
                        ),
                        child: Text(
                          'Question $questionNumber of $totalQuestions',
                          style: AppFonts.bodySmall.copyWith(
                            color: accentColor,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: QuizConstants.badgePadding,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.greyLight,
                          borderRadius: BorderRadius.circular(
                            QuizConstants.badgeBorderRadius,
                          ),
                        ),
                        child: Text(
                          '${(progress * 100).toInt()}%',
                          style: AppFonts.bodySmall.copyWith(
                            color: AppColors.textSecondary,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: QuizConstants.questionCardPadding),
                  Text(
                    question.text,
                    style: AppFonts.displaySmall.copyWith(
                      color: AppColors.textPrimary,
                      height: 1.5,
                      letterSpacing: 0.3,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

