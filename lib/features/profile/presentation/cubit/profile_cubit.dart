import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/repositories/stats_repository.dart';
import '../../domain/entities/user_stats.dart';
import '../../domain/entities/achievement.dart';
import '../../../../core/services/logger_service.dart';
import '../../../../core/services/study_streak_service.dart';
import 'profile_state.dart';

class ProfileCubit extends Cubit<ProfileState> {
  final StatsRepository statsRepository;
  final StudyStreakService streakService;

  ProfileCubit({
    required this.statsRepository,
    StudyStreakService? streakService,
  })  : streakService = streakService ?? StudyStreakService(),
        super(ProfileState(stats: const UserStats())) {
    loadStats();
  }

  Future<void> loadStats() async {
    emit(state.copyWith(isLoading: true, clearError: true));

    try {
      final stats = await statsRepository.getStats();
      final currentStreak = await streakService.getCurrentStreak();
      final lastStudyDate = await streakService.getLastStudyDate();
      
      final updatedStats = stats.copyWith(
        studyStreak: currentStreak,
        lastStudyDate: lastStudyDate,
      );
      
      final achievements = _calculateAchievements(updatedStats);

      emit(
        state.copyWith(
          stats: updatedStats,
          achievements: achievements,
          isLoading: false,
        ),
      );
    } catch (e, stackTrace) {
      LoggerService.error('Failed to load stats', e, stackTrace);
      emit(
        state.copyWith(
          isLoading: false,
          error: e.toString(),
        ),
      );
    }
  }

  Future<void> refreshStats() async {
    await loadStats();
  }

  Future<void> resetStats() async {
    emit(state.copyWith(isLoading: true));

    try {
      await statsRepository.resetStats();
      await loadStats();
    } catch (e, stackTrace) {
      LoggerService.error('Failed to reset stats', e, stackTrace);
      emit(
        state.copyWith(
          isLoading: false,
          error: e.toString(),
        ),
      );
    }
  }

  List<Achievement> _calculateAchievements(UserStats stats) {
    final achievements = <Achievement>[];

    if (stats.totalLessonsCompleted >= 1) {
      achievements.add(
        const Achievement(
          id: 'first_lesson',
          title: 'First Lesson Completed',
          description: 'You completed your first lesson!',
          icon: '🎓',
          unlocked: true,
        ),
      );
    }

    if (stats.totalQuestionsAnswered >= 10) {
      achievements.add(
        const Achievement(
          id: 'ten_questions',
          title: '10 Questions Answered',
          description: 'You answered 10 questions!',
          icon: '💯',
          unlocked: true,
        ),
      );
    }

    if (stats.totalLessonsCompleted >= 5) {
      achievements.add(
        const Achievement(
          id: 'five_lessons',
          title: '5 Lessons Completed',
          description: 'You completed 5 lessons!',
          icon: '⭐',
          unlocked: true,
        ),
      );
    }

    if (stats.overallPercentage >= 90) {
      achievements.add(
        const Achievement(
          id: 'high_score',
          title: 'High Score',
          description: 'You achieved 90% accuracy!',
          icon: '🌟',
          unlocked: true,
        ),
      );
    }

    // Check for perfect lesson (100% in any completed lesson)
    final hasPerfectLesson = stats.subjectStats.any(
      (subjectStat) =>
          subjectStat.lessonsCompleted > 0 &&
          subjectStat.questionsAnswered > 0 &&
          subjectStat.percentage == 100,
    );
    if (hasPerfectLesson) {
      achievements.add(
        const Achievement(
          id: 'perfect_lesson',
          title: 'Perfect Lesson',
          description: 'You got 100% correct in a lesson!',
          icon: '🏆',
          unlocked: true,
        ),
      );
    }

    return achievements;
  }
}

