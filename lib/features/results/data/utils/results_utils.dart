import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../constants/results_constants.dart';

class ResultsUtils {
  ResultsUtils._();

  static Color getSubjectColor(String subject) {
    switch (subject.toLowerCase()) {
      case 'math':
        return AppColors.mathPrimary;
      case 'physics':
        return AppColors.physicsPrimary;
      case 'chemistry':
        return AppColors.chemistryPrimary;
      case 'biology':
        return AppColors.biologyPrimary;
      case 'geography':
        return AppColors.geographyPrimary;
      default:
        return AppColors.mathPrimary;
    }
  }

  static int calculatePercentage(int score, int total) {
    if (total == 0) return 0;
    return (score / total * 100).round();
  }

  static String getFeedbackMessage(int percentage) {
    if (percentage >= ResultsConstants.excellentThreshold) {
      return 'Excellent! 🌟';
    } else if (percentage >= ResultsConstants.greatThreshold) {
      return 'Great job! 👍';
    } else if (percentage >= ResultsConstants.goodThreshold) {
      return 'Good effort! 💪';
    } else {
      return 'Keep practicing! 📚';
    }
  }

  static bool isSuccess(int percentage) {
    return percentage >= ResultsConstants.greatThreshold;
  }

  static String getSubjectDisplayName(String subject) {
    switch (subject.toLowerCase()) {
      case 'math':
        return 'Math';
      case 'physics':
        return 'Physics';
      case 'chemistry':
        return 'Chemistry';
      case 'biology':
        return 'Biology';
      case 'geography':
        return 'Geography';
      default:
        return 'Math';
    }
  }
}

