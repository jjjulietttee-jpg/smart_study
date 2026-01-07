import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';

class StatItem {
  final String title;
  final String value;
  final IconData icon;
  final Color color;

  const StatItem({
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
  });
}

class StatItemFactory {
  StatItemFactory._();

  static List<StatItem> createFromStats({
    required int totalLessonsCompleted,
    required int totalQuestionsAnswered,
    required int overallPercentage,
    required int studySessions,
  }) {
    return [
      StatItem(
        title: 'Lessons',
        value: '$totalLessonsCompleted',
        icon: Icons.book,
        color: AppColors.mathPrimary,
      ),
      StatItem(
        title: 'Questions',
        value: '$totalQuestionsAnswered',
        icon: Icons.quiz,
        color: AppColors.physicsPrimary,
      ),
      StatItem(
        title: 'Accuracy',
        value: '$overallPercentage%',
        icon: Icons.trending_up,
        color: AppColors.chemistryPrimary,
      ),
      StatItem(
        title: 'Sessions',
        value: '$studySessions',
        icon: Icons.school,
        color: AppColors.mathPrimary,
      ),
    ];
  }
}

