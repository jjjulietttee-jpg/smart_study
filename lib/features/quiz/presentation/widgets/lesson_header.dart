import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/navigation/data/constants/navigation_icons.dart';
import '../../domain/entities/subject.dart';

class LessonHeader extends StatelessWidget {
  final SubjectType subject;
  final String lessonTitle;

  const LessonHeader({
    super.key,
    required this.subject,
    this.lessonTitle = 'Basic',
  });

  Color _getSubjectColor() {
    switch (subject) {
      case SubjectType.math:
        return AppColors.mathPrimary;
      case SubjectType.physics:
        return AppColors.physicsPrimary;
      case SubjectType.chemistry:
        return AppColors.chemistryPrimary;
      case SubjectType.biology:
        return AppColors.biologyPrimary;
      case SubjectType.geography:
        return AppColors.geographyPrimary;
    }
  }

  IconData _getSubjectIcon() {
    switch (subject) {
      case SubjectType.math:
        return NavigationIcons.math;
      case SubjectType.physics:
        return NavigationIcons.physics;
      case SubjectType.chemistry:
        return NavigationIcons.chemistry;
      case SubjectType.biology:
        return Icons.eco;
      case SubjectType.geography:
        return Icons.public;
    }
  }

  String _getSubjectName() {
    switch (subject) {
      case SubjectType.math:
        return 'Math';
      case SubjectType.physics:
        return 'Physics';
      case SubjectType.chemistry:
        return 'Chemistry';
      case SubjectType.biology:
        return 'Biology';
      case SubjectType.geography:
        return 'Geography';
    }
  }

  @override
  Widget build(BuildContext context) {
    final color = _getSubjectColor();
    final icon = _getSubjectIcon();
    final subjectName = _getSubjectName();

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            color.withOpacity(0.15),
            color.withOpacity(0.05),
          ],
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: color.withOpacity(0.2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              icon,
              color: color,
              size: 28,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  subjectName,
                  style: TextStyle(
                    fontSize: 14,
                    color: AppColors.textSecondary,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  '$lessonTitle Lesson',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

