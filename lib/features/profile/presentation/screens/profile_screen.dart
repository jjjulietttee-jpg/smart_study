import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:smart_study/features/profile/data/models/stat_item.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_fonts.dart';
import '../../../../core/navigation/data/constants/bottom_navigation_ui_constants.dart';
import '../../../../core/services/lesson_progress_service.dart';
import '../../../../core/bloc/bloc_providers.dart' as bloc_providers;
import '../../../../core/shared/widgets/primary_button.dart';
import '../../data/constants/profile_constants.dart';
import '../cubit/profile_cubit.dart';
import '../cubit/profile_state.dart';
import '../widgets/user_card.dart';
import '../widgets/stats_grid.dart';
import '../widgets/achievement_card.dart';
import '../widgets/progress_indicator_widget.dart';
import '../widgets/reset_progress_dialog.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  void initState() {
    super.initState();
    // Обновляем статистику при открытии экрана
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        context.read<ProfileCubit>().refreshStats();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProfileCubit, ProfileState>(
      builder: (context, state) {
        if (state.isLoading && state.stats.totalLessonsCompleted == 0) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        final stats = state.stats;
        final statsItems = StatItemFactory.createFromStats(
          totalLessonsCompleted: stats.totalLessonsCompleted,
          totalQuestionsAnswered: stats.totalQuestionsAnswered,
          overallPercentage: stats.overallPercentage,
          studySessions: stats.studySessions,
        );

        return Container(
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
            child: RefreshIndicator(
              onRefresh: () async {
                context.read<ProfileCubit>().refreshStats();
              },
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: EdgeInsets.only(
                  left: ProfileConstants.horizontalPadding,
                  right: ProfileConstants.horizontalPadding,
                  top: ProfileConstants.topPadding,
                  bottom:
                      BottomNavigationUIConstants.barHeight +
                      BottomNavigationUIConstants.verticalPadding +
                      ProfileConstants.bottomPadding,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: ProfileConstants.topPadding),
                    UserCard(
                      name: stats.name,
                      bestSubject: stats.bestSubject,
                      studyStreak: stats.studyStreak,
                    ),
                    const SizedBox(height: ProfileConstants.topPadding),
                    Text(
                      'Overall Statistics',
                      style: AppFonts.headlineLarge.copyWith(
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: ProfileConstants.titleSpacing),
                    StatsGrid(statsItems: statsItems),
                    const SizedBox(height: ProfileConstants.sectionSpacing),
                    Text(
                      'Subject Progress',
                      style: AppFonts.headlineLarge.copyWith(
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: ProfileConstants.titleSpacing),
                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: stats.subjectStats.length,
                      itemBuilder: (context, index) {
                        final subjectStat = stats.subjectStats[index];
                        return Padding(
                          padding: const EdgeInsets.only(
                            bottom: ProfileConstants.itemSpacing,
                          ),
                          child: ProgressIndicatorWidget(
                            subject: subjectStat.subject,
                            percentage: subjectStat.percentage,
                            current: subjectStat.correctAnswers,
                            total: subjectStat.questionsAnswered > 0
                                ? subjectStat.questionsAnswered
                                : 1,
                          ),
                        );
                      },
                    ),
                    if (state.achievements.isNotEmpty) ...[
                      const SizedBox(height: ProfileConstants.sectionSpacing),
                      Text(
                        'Achievements',
                        style: AppFonts.headlineLarge.copyWith(
                          color: AppColors.textPrimary,
                        ),
                      ),
                      const SizedBox(height: ProfileConstants.titleSpacing),
                      ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: state.achievements.length,
                        itemBuilder: (context, index) {
                          final achievement = state.achievements[index];
                          return Padding(
                            padding: const EdgeInsets.only(
                              bottom: ProfileConstants.itemSpacing,
                            ),
                            child: AchievementCard(achievement: achievement),
                          );
                        },
                      ),
                    ],
                    const SizedBox(height: ProfileConstants.resetButtonSpacing),
                    PrimaryButton(
                      text: 'Favorite Questions',
                      backgroundColor: AppColors.mathPrimary,
                      onPressed: () {
                        context.go('/favorites');
                      },
                    ),
                    const SizedBox(height: ProfileConstants.resetButtonSpacing),
                    PrimaryButton(
                      text: 'Reset Progress',
                      backgroundColor: AppColors.errorRed,
                      onPressed: () async {
                        // Сохраняем контекст перед асинхронными операциями
                        final cubit = context.read<ProfileCubit>();
                        final progressService = bloc_providers
                            .getIt<LessonProgressService>();

                        await ResetProgressDialog.show(
                          context,
                          onReset: () async {
                            // Проверяем mounted перед использованием контекста
                            if (!context.mounted) return;

                            // Сбрасываем статистику
                            await cubit.resetStats();

                            // Очищаем last lesson progress чтобы Study открывал первый урок
                            await progressService.clearLastLesson();
                          },
                        );
                      },
                    ),
                    const SizedBox(height: ProfileConstants.resetButtonSpacing),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
