import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../data/constants/results_constants.dart';

class ResultsIcon extends StatelessWidget {
  final bool isSuccess;
  final Color color;

  const ResultsIcon({
    super.key,
    required this.isSuccess,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(
        ResultsConstants.iconContainerPadding,
      ),
      decoration: BoxDecoration(
        color: isSuccess
            ? AppColors.successGreenAccent
            : AppColors.greyLight,
        shape: BoxShape.circle,
      ),
      child: Icon(
        isSuccess ? Icons.check_circle : Icons.trending_up,
        size: ResultsConstants.iconSize,
        color: isSuccess ? AppColors.successGreen : color,
      ),
    );
  }
}


