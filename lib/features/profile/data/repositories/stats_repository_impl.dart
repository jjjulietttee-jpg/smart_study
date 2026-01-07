import '../../domain/entities/user_stats.dart';
import '../../domain/repositories/stats_repository.dart';
import '../../../../core/services/logger_service.dart';
import '../datasources/stats_local_datasource.dart';
import '../models/user_stats_dto.dart';

class StatsRepositoryImpl implements StatsRepository {
  final StatsLocalDataSource localDataSource;

  StatsRepositoryImpl({required this.localDataSource});

  @override
  Future<UserStats> getStats() async {
    try {
      final dto = await localDataSource.getStats();
      if (dto == null) {
        return const UserStats();
      }
      return dto.toEntity();
    } catch (e, stackTrace) {
      LoggerService.error('Failed to get stats', e, stackTrace);
      rethrow;
    }
  }

  @override
  Future<void> saveStats(UserStats stats) async {
    try {
      final dto = UserStatsDto.fromEntity(stats);
      await localDataSource.saveStats(dto);
    } catch (e, stackTrace) {
      LoggerService.error('Failed to save stats', e, stackTrace);
      rethrow;
    }
  }

  @override
  Future<void> incrementStudySession() async {
    try {
      final currentStats = await getStats();
      final updatedStats = currentStats.copyWith(
        studySessions: currentStats.studySessions + 1,
      );
      await saveStats(updatedStats);
    } catch (e, stackTrace) {
      LoggerService.error('Failed to increment study session', e, stackTrace);
      rethrow;
    }
  }

  @override
  Future<void> updateQuizResult({
    required int correctAnswers,
    required int totalQuestions,
    required subject,
  }) async {
    try {
      final currentStats = await getStats();
    
    final updatedSubjectStats = currentStats.subjectStats.map((subjectStat) {
      if (subjectStat.subject == subject) {
        return subjectStat.copyWith(
          lessonsCompleted: subjectStat.lessonsCompleted + 1,
          questionsAnswered: subjectStat.questionsAnswered + totalQuestions,
          correctAnswers: subjectStat.correctAnswers + correctAnswers,
          // totalQuestions - это фиксированное количество вопросов в уроке, не накапливается
          // Устанавливаем его только если он еще не установлен
          totalQuestions: subjectStat.totalQuestions == 0 
              ? totalQuestions 
              : subjectStat.totalQuestions,
        );
      }
      return subjectStat;
    }).toList();
    
    // Если предмета еще нет в списке, добавляем его
    final subjectExists = updatedSubjectStats.any(
      (stat) => stat.subject == subject,
    );
    if (!subjectExists) {
      updatedSubjectStats.add(
        SubjectStats(
          subject: subject,
          lessonsCompleted: 1,
          questionsAnswered: totalQuestions,
          correctAnswers: correctAnswers,
          totalQuestions: totalQuestions,
        ),
      );
    }

    final updatedStats = currentStats.copyWith(
      totalLessonsCompleted: currentStats.totalLessonsCompleted + 1,
      totalQuestionsAnswered: currentStats.totalQuestionsAnswered + totalQuestions,
      totalCorrectAnswers: currentStats.totalCorrectAnswers + correctAnswers,
      subjectStats: updatedSubjectStats,
    );

      await saveStats(updatedStats);
    } catch (e, stackTrace) {
      LoggerService.error('Failed to update quiz result', e, stackTrace);
      rethrow;
    }
  }

  @override
  Future<void> resetStats() async {
    try {
      await localDataSource.clearStats();
    } catch (e, stackTrace) {
      LoggerService.error('Failed to reset stats', e, stackTrace);
      rethrow;
    }
  }
}

