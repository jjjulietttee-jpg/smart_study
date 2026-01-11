import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_fonts.dart';
import '../../domain/entities/question.dart';
import '../../data/utils/subject_utils.dart';
import '../../data/constants/quiz_constants.dart';
import '../../../favorites/presentation/cubit/favorites_cubit.dart';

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
          mainAxisSize: MainAxisSize.min,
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
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Flexible(
                        child: Container(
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
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ),
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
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
                          const SizedBox(width: 8),
                          FavoriteButton(question: question),
                        ],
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

class FavoriteButton extends StatefulWidget {
  final Question question;

  const FavoriteButton({super.key, required this.question});

  @override
  State<FavoriteButton> createState() => _FavoriteButtonState();
}

class _FavoriteButtonState extends State<FavoriteButton> {
  bool _isFavorite = false;

  @override
  void initState() {
    super.initState();
    _checkFavorite();
  }

  Future<void> _checkFavorite() async {
    try {
      final cubit = context.read<FavoritesCubit>();
      final isFavorite = await cubit.isFavorite(widget.question);
      if (mounted) {
        setState(() {
          _isFavorite = isFavorite;
        });
      }
    } catch (_) {
      if (mounted) {
        setState(() {
          _isFavorite = false;
        });
      }
    }
  }

  Future<void> _toggleFavorite() async {
    // Оптимистичное обновление UI
    setState(() {
      _isFavorite = !_isFavorite;
    });

    try {
      final cubit = context.read<FavoritesCubit>();
      await cubit.toggleFavorite(widget.question);
      // Обновляем состояние на актуальное после операции
      await _checkFavorite();
    } catch (_) {
      // В случае ошибки возвращаем предыдущее состояние
      if (mounted) {
        setState(() {
          _isFavorite = !_isFavorite;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    try {
      context.read<FavoritesCubit>();
    } catch (_) {
      return const SizedBox.shrink();
    }

    return IconButton(
      icon: _isFavorite
          ? Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.amber.withOpacity(0.5),
                    blurRadius: 8,
                    spreadRadius: 2,
                  ),
                ],
              ),
              child: const Icon(
                Icons.star,
                color: Colors.amber,
                size: 28,
              ),
            )
          : const Icon(
              Icons.star_border,
              color: AppColors.textLight,
              size: 24,
            ),
      onPressed: _toggleFavorite,
      splashRadius: 20,
    );
  }
}
