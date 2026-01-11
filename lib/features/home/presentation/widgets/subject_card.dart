import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_fonts.dart';
import '../../../../core/navigation/data/constants/navigation_icons.dart';
import '../../../quiz/domain/entities/subject.dart';
import '../../../quiz/data/utils/subject_utils.dart';
import '../../data/constants/subject_card_constants.dart';

class SubjectCard extends StatelessWidget {
  final Subject subject;
  final VoidCallback onTap;

  const SubjectCard({super.key, required this.subject, required this.onTap});

  Color _getSubjectAccent() {
    switch (subject.type) {
      case SubjectType.math:
        return AppColors.mathAccent;
      case SubjectType.physics:
        return AppColors.physicsAccent;
      case SubjectType.chemistry:
        return AppColors.chemistryAccent;
      case SubjectType.biology:
        return AppColors.biologyAccent;
      case SubjectType.geography:
        return AppColors.geographyAccent;
    }
  }

  List<Color> _getSubjectGradient() {
    switch (subject.type) {
      case SubjectType.math:
        return [AppColors.mathGradientStart, AppColors.mathGradientEnd];
      case SubjectType.physics:
        return [AppColors.physicsGradientStart, AppColors.physicsGradientEnd];
      case SubjectType.chemistry:
        return [
          AppColors.chemistryGradientStart,
          AppColors.chemistryGradientEnd,
        ];
      case SubjectType.biology:
        return [
          AppColors.biologyGradientStart,
          AppColors.biologyGradientEnd,
        ];
      case SubjectType.geography:
        return [
          AppColors.geographyGradientStart,
          AppColors.geographyGradientEnd,
        ];
    }
  }

  Color _getSubjectGlow() {
    switch (subject.type) {
      case SubjectType.math:
        return AppColors.glowBlue;
      case SubjectType.physics:
        return AppColors.glowPurple;
      case SubjectType.chemistry:
        return AppColors.glowGreen;
      case SubjectType.biology:
        return const Color(0x40EF4444);
      case SubjectType.geography:
        return const Color(0x40F59E0B);
    }
  }

  IconData _getSubjectIcon() {
    switch (subject.type) {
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

  @override
  Widget build(BuildContext context) {
    final color = SubjectUtils.getSubjectColor(subject.type);
    final icon = _getSubjectIcon();
    final accent = _getSubjectAccent();
    final gradient = _getSubjectGradient();
    final glow = _getSubjectGlow();

    return Card(
      elevation: 6,
      shadowColor: glow,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(SubjectCardConstants.cardBorderRadius),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(SubjectCardConstants.cardBorderRadius),
        child: Container(
          padding: const EdgeInsets.all(SubjectCardConstants.cardPadding),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(SubjectCardConstants.cardBorderRadius),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                gradient[0].withOpacity(0.15),
                gradient[1].withOpacity(0.08),
                accent.withOpacity(0.3),
              ],
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(SubjectCardConstants.iconContainerPadding),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.15),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, size: SubjectCardConstants.iconSize, color: color),
              ),
              const SizedBox(height: SubjectCardConstants.spacingAfterIcon),
              Text(
                subject.name,
                style: AppFonts.displaySmall.copyWith(
                  color: AppColors.textPrimary,
                  letterSpacing: 0.5,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
