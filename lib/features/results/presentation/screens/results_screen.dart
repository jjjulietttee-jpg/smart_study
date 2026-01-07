import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../data/constants/results_constants.dart';
import '../../data/models/results_data.dart';
import '../../data/utils/results_utils.dart';
import '../widgets/results_card.dart';
import '../widgets/results_actions.dart';

class ResultsScreen extends StatelessWidget {
  final int score;
  final int total;
  final String subject;

  const ResultsScreen({
    super.key,
    required this.score,
    required this.total,
    required this.subject,
  });

  ResultsData _calculateResults() {
    final percentage = ResultsUtils.calculatePercentage(score, total);
    final color = ResultsUtils.getSubjectColor(subject);
    final feedback = ResultsUtils.getFeedbackMessage(percentage);
    final isSuccess = ResultsUtils.isSuccess(percentage);
    return ResultsData(
      percentage: percentage,
      color: color,
      feedback: feedback,
      isSuccess: isSuccess,
    );
  }

  @override
  Widget build(BuildContext context) {
    final results = _calculateResults();

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              AppColors.scaffoldBgGradientStart,
              AppColors.scaffoldBgGradientEnd,
            ],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: ResultsConstants.horizontalPadding,
            ),
            child: Column(
              children: [
                const SizedBox(height: ResultsConstants.topPadding),
                ResultsCard(
                  score: score,
                  total: total,
                  percentage: results.percentage,
                  color: results.color,
                  feedback: results.feedback,
                  isSuccess: results.isSuccess,
                ),
                const Spacer(),
                ResultsActions(subject: subject, color: results.color),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
