import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_fonts.dart';
import '../../../../core/navigation/data/constants/navigation_constants.dart';
import '../../../../core/navigation/data/constants/bottom_navigation_ui_constants.dart';
import '../../../quiz/domain/entities/subject.dart';
import '../../data/constants/home_constants.dart';
import '../widgets/subject_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  void _onSubjectTap(BuildContext context, Subject subject) {
    context.push('${NavigationConstants.levels}/${subject.type.name}');
  }

  @override
  Widget build(BuildContext context) {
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
              horizontal: HomeConstants.horizontalPadding,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: HomeConstants.topPadding),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: HomeConstants.headerHorizontalPadding,
                    vertical: HomeConstants.headerVerticalPadding,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(
                              HomeConstants.iconPadding,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.mathPrimary.withOpacity(0.15),
                              borderRadius: BorderRadius.circular(
                                HomeConstants.iconContainerBorderRadius,
                              ),
                            ),
                            child: const Icon(
                              Icons.school,
                              color: AppColors.mathPrimary,
                              size: HomeConstants.iconSize,
                            ),
                          ),
                          const SizedBox(
                            width: HomeConstants.spacingBetweenIconAndText,
                          ),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Smart Study',
                                  style: AppFonts.displayLarge.copyWith(
                                    color: AppColors.textPrimary,
                                    letterSpacing: -0.5,
                                  ),
                                ),
                                const SizedBox(
                                  height:
                                      HomeConstants.spacingBetweenTitleAndSubtitle,
                                ),
                                Text(
                                  'Learn step by step',
                                  style: AppFonts.bodyLarge.copyWith(
                                    color: AppColors.textSecondary,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: ListView.separated(
                    padding: EdgeInsets.only(
                      bottom:
                          BottomNavigationUIConstants.barHeight +
                          BottomNavigationUIConstants.verticalPadding +
                          HomeConstants.topPadding,
                    ),
                    itemCount: HomeConstants.subjects.length,
                    separatorBuilder: (context, index) => const SizedBox(
                      height: HomeConstants.subjectCardSpacing,
                    ),
                    itemBuilder: (context, index) {
                      final subject = HomeConstants.subjects[index];
                      return SubjectCard(
                        subject: subject,
                        onTap: () => _onSubjectTap(context, subject),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
