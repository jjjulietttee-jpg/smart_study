import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_fonts.dart';
import '../../../quiz/domain/entities/question.dart';
import '../../../quiz/data/utils/subject_utils.dart';
import '../cubit/favorites_cubit.dart';

class FavoritesQuestionItem extends StatelessWidget {
  final Question question;

  const FavoritesQuestionItem({
    super.key,
    required this.question,
  });

  @override
  Widget build(BuildContext context) {
    final accentColor = SubjectUtils.getSubjectColor(question.subject);

    return Container(
      decoration: BoxDecoration(
        color: AppColors.cardBg,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: accentColor.withOpacity(0.2),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: accentColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    SubjectUtils.getSubjectName(question.subject),
                    style: AppFonts.bodySmall.copyWith(
                      color: accentColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                IconButton(
                  icon: const Icon(
                    Icons.star,
                    color: Colors.amber,
                  ),
                  onPressed: () {
                    context.read<FavoritesCubit>().toggleFavorite(question);
                  },
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              question.text,
              style: AppFonts.headlineSmall.copyWith(
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 12),
            ...question.options.asMap().entries.map((entry) {
              final index = entry.key;
              final option = entry.value;
              final isCorrect = index == question.correctAnswerIndex;

              return Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Row(
                  children: [
                    Container(
                      width: 24,
                      height: 24,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: isCorrect
                            ? AppColors.successGreen.withOpacity(0.1)
                            : AppColors.greyLight,
                        border: Border.all(
                          color: isCorrect
                              ? AppColors.successGreen
                              : AppColors.greyMedium,
                          width: 2,
                        ),
                      ),
                      child: Center(
                        child: Text(
                          String.fromCharCode(65 + index),
                          style: AppFonts.bodySmall.copyWith(
                            color: isCorrect
                                ? AppColors.successGreen
                                : AppColors.textSecondary,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        option,
                        style: AppFonts.bodyMedium.copyWith(
                          color: isCorrect
                              ? AppColors.successGreen
                              : AppColors.textPrimary,
                          fontWeight:
                              isCorrect ? FontWeight.w600 : FontWeight.normal,
                        ),
                      ),
                    ),
                    if (isCorrect)
                      const Icon(
                        Icons.check_circle,
                        color: AppColors.successGreen,
                        size: 20,
                      ),
                  ],
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}
