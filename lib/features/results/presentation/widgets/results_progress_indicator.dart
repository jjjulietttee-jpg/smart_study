import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_fonts.dart';
import '../../data/constants/results_constants.dart';

class ResultsProgressIndicator extends StatelessWidget {
  final int score;
  final int total;
  final int percentage;
  final Color color;

  const ResultsProgressIndicator({
    super.key,
    required this.score,
    required this.total,
    required this.percentage,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final isSmallScreen = screenHeight < 700;
    final size = isSmallScreen
        ? ResultsConstants.progressIndicatorSize * 0.8
        : ResultsConstants.progressIndicatorSize;
    final innerSize = isSmallScreen
        ? ResultsConstants.progressIndicatorInnerSize * 0.8
        : ResultsConstants.progressIndicatorInnerSize;

    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          SizedBox(
            width: size,
            height: size,
            child: CircularProgressIndicator(
              value: percentage / 100,
              strokeWidth: ResultsConstants.progressIndicatorStrokeWidth,
              backgroundColor: AppColors.greyLight,
              valueColor: AlwaysStoppedAnimation<Color>(color),
            ),
          ),
          Container(
            width: innerSize,
            height: innerSize,
            decoration: BoxDecoration(
              color: color.withOpacity(
                ResultsConstants.progressIndicatorInnerBgOpacity,
              ),
              shape: BoxShape.circle,
            ),
          ),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                '$score',
                style: AppFonts.displayLarge.copyWith(
                  color: color,
                  height: 1.0,
                ),
              ),
              Text(
                '/ $total',
                style: AppFonts.headlineLarge.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(
                height: ResultsConstants.progressIndicatorInnerPadding,
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: ResultsConstants.percentageHorizontalPadding,
                  vertical: ResultsConstants.percentageVerticalPadding,
                ),
                decoration: BoxDecoration(
                  color: color.withOpacity(
                    ResultsConstants.percentageBgOpacity,
                  ),
                  borderRadius: BorderRadius.circular(
                    ResultsConstants.percentageBorderRadius,
                  ),
                ),
                child: Text(
                  '$percentage%',
                  style: AppFonts.headlineMedium.copyWith(
                    color: color,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}


