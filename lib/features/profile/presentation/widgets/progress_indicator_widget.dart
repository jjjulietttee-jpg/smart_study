import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../quiz/domain/entities/subject.dart';

class ProgressIndicatorWidget extends StatelessWidget {
  final SubjectType subject;
  final int percentage;
  final int current;
  final int total;

  const ProgressIndicatorWidget({
    super.key,
    required this.subject,
    required this.percentage,
    required this.current,
    required this.total,
  });

  Color _getSubjectColor() {
    switch (subject) {
      case SubjectType.math:
        return AppColors.mathPrimary;
      case SubjectType.physics:
        return AppColors.physicsPrimary;
      case SubjectType.chemistry:
        return AppColors.chemistryPrimary;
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
    }
  }

  IconData _getSubjectIcon() {
    switch (subject) {
      case SubjectType.math:
        return Icons.calculate;
      case SubjectType.physics:
        return Icons.science;
      case SubjectType.chemistry:
        return Icons.eco;
    }
  }

  @override
  Widget build(BuildContext context) {
    final color = _getSubjectColor();
    final subjectName = _getSubjectName();
    final icon = _getSubjectIcon();

    return Card(
      elevation: 4,
      shadowColor: color.withOpacity(0.3),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [color.withOpacity(0.1), color.withOpacity(0.05)],
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(icon, color: color, size: 20),
                ),
                const SizedBox(width: 12),
                Text(
                  subjectName,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
                const Spacer(),
                Text(
                  '$percentage%',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: LinearProgressIndicator(
                value: percentage / 100,
                minHeight: 12,
                backgroundColor: AppColors.greyMedium,
                valueColor: AlwaysStoppedAnimation<Color>(color),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              '$current / $total questions',
              style: TextStyle(
                fontSize: 13,
                color: AppColors.textSecondary,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
