import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../data/constants/results_constants.dart';
import '../../data/models/results_data.dart';
import '../../data/utils/results_utils.dart';
import '../widgets/results_card.dart';
import '../widgets/results_actions.dart';
import '../widgets/results_time_display.dart';

class ResultsScreen extends StatelessWidget {
  final int score;
  final int total;
  final String subject;
  final int? level;
  final String? difficulty;
  final Duration? elapsedTime;
  final bool isReview;

  const ResultsScreen({
    super.key,
    required this.score,
    required this.total,
    required this.subject,
    this.level,
    this.difficulty,
    this.elapsedTime,
    this.isReview = false,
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
          child: LayoutBuilder(
            builder: (context, constraints) {
              return SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    minHeight: constraints.maxHeight,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: ResultsConstants.horizontalPadding,
                    ),
                    child: IntrinsicHeight(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const SizedBox(height: ResultsConstants.topPadding),
                          ResultsCard(
                            score: score,
                            total: total,
                            percentage: results.percentage,
                            color: results.color,
                            feedback: results.feedback,
                            isSuccess: results.isSuccess,
                            subject: subject,
                            level: level,
                          ),
                          const SizedBox(height: ResultsConstants.spacingBetweenElements),
                          ResultsTimeDisplay(elapsedTime: elapsedTime),
                          SizedBox(
                            height: constraints.maxHeight > 700
                                ? 40.0
                                : 16.0,
                          ),
                          ResultsActions(
                            subject: subject,
                            level: level,
                            color: results.color,
                            difficulty: difficulty,
                            isReview: isReview,
                          ),
                          SizedBox(
                            height: MediaQuery.of(context).viewPadding.bottom + 16,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
