import '../entities/user_stats.dart';

abstract class StatsRepository {
  Future<UserStats> getStats();
  Future<void> saveStats(UserStats stats);
  Future<void> incrementStudySession();
  Future<void> updateQuizResult({
    required int correctAnswers,
    required int totalQuestions,
    required subject,
  });
  Future<void> resetStats();
}

