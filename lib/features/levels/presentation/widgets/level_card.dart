import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_fonts.dart';
import '../../domain/entities/level.dart';

class LevelCard extends StatelessWidget {
  final Level level;
  final Color subjectColor;
  final bool isUnlocked;
  final bool isCompleted;
  final VoidCallback onTap;

  const LevelCard({
    super.key,
    required this.level,
    required this.subjectColor,
    required this.isUnlocked,
    this.isCompleted = false,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: isUnlocked ? onTap : null,
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: isUnlocked ? AppColors.cardBg : AppColors.greyLight.withOpacity(0.5),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isUnlocked
                ? subjectColor.withOpacity(0.3)
                : AppColors.greyMedium,
            width: 2,
          ),
          boxShadow: isUnlocked
              ? [
                  BoxShadow(
                    color: subjectColor.withOpacity(0.2),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ]
              : null,
        ),
        child: Row(
          children: [
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                color: isUnlocked
                    ? subjectColor.withOpacity(0.15)
                    : AppColors.greyMedium.withOpacity(0.3),
                shape: BoxShape.circle,
              ),
              child: Center(
                child: isUnlocked
                    ? Text(
                        '${level.number}',
                        style: AppFonts.headlineLarge.copyWith(
                          color: subjectColor,
                          fontWeight: FontWeight.bold,
                        ),
                      )
                    : const Icon(
                        Icons.lock,
                        color: AppColors.textSecondary,
                        size: 24,
                      ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    level.name,
                    style: AppFonts.headlineMedium.copyWith(
                      color: isUnlocked
                          ? AppColors.textPrimary
                          : AppColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    level.description,
                    style: AppFonts.bodySmall.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            if (isCompleted)
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: AppColors.successGreen.withOpacity(0.15),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.check,
                  color: AppColors.successGreen,
                  size: 16,
                ),
              )
            else if (isUnlocked)
              Icon(
                Icons.arrow_forward_ios,
                color: subjectColor,
                size: 20,
              ),
          ],
        ),
      ),
    );
  }
}
