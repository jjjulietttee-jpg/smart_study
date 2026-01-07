import 'package:flutter/material.dart';
import 'package:smart_study/features/quiz/domain/entities/subject.dart';
import '../../../../core/theme/app_colors.dart';

class SubjectUtils {
  SubjectUtils._();

  static SubjectType parseSubject(String subject) {
    switch (subject.toLowerCase()) {
      case 'math':
        return SubjectType.math;
      case 'physics':
        return SubjectType.physics;
      case 'chemistry':
        return SubjectType.chemistry;
      default:
        return SubjectType.math;
    }
  }

  static Color getSubjectColor(SubjectType subject) {
    switch (subject) {
      case SubjectType.math:
        return AppColors.mathPrimary;
      case SubjectType.physics:
        return AppColors.physicsPrimary;
      case SubjectType.chemistry:
        return AppColors.chemistryPrimary;
    }
  }

  static String getSubjectName(SubjectType subject) {
    switch (subject) {
      case SubjectType.math:
        return 'Math';
      case SubjectType.physics:
        return 'Physics';
      case SubjectType.chemistry:
        return 'Chemistry';
    }
  }
}
