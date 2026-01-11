import '../../domain/repositories/favorites_repository.dart';
import '../../../quiz/domain/entities/question.dart';
import '../../../quiz/domain/entities/subject.dart';
import '../../../quiz/domain/entities/difficulty.dart';
import '../../../quiz/domain/repositories/question_repository.dart';
import '../../../../core/services/logger_service.dart';
import '../datasources/favorites_local_datasource.dart';

class FavoritesRepositoryImpl implements FavoritesRepository {
  final FavoritesLocalDataSource localDataSource;
  final QuestionRepository questionRepository;

  FavoritesRepositoryImpl({
    required this.localDataSource,
    required this.questionRepository,
  });

  @override
  Future<List<Question>> getFavoriteQuestions() async {
    try {
      final favoriteIds = await localDataSource.getFavoriteQuestionIds();
      if (favoriteIds.isEmpty) return [];

      final allQuestions = <Question>[];
      // Получаем вопросы из всех уровней и сложностей
      for (final subject in SubjectType.values) {
        for (int level = 1; level <= 5; level++) {
          for (final difficulty in DifficultyLevel.values) {
            try {
              final questions = await questionRepository.getQuestions(
                subject,
                level,
                difficulty,
              );
              allQuestions.addAll(questions);
            } catch (_) {
              // Игнорируем ошибки для комбинаций, где нет вопросов
            }
          }
        }
      }

      // Фильтруем по ID, убирая дубликаты с суффиксом уровня
      final matchedQuestions = <Question>[];
      for (final question in allQuestions) {
        // Проверяем точное совпадение ID или ID с суффиксом уровня
        final baseId = question.id.split('_l').first;
        if (favoriteIds.contains(question.id) || favoriteIds.contains(baseId)) {
          matchedQuestions.add(question);
        }
      }

      return matchedQuestions;
    } catch (e, stackTrace) {
      LoggerService.error('Failed to get favorite questions', e, stackTrace);
      rethrow;
    }
  }

  @override
  Future<void> toggleFavorite(Question question) async {
    try {
      final isFavorite = await localDataSource.isFavorite(question.id);
      if (isFavorite) {
        await localDataSource.removeFavorite(question.id);
      } else {
        await localDataSource.addFavorite(question.id);
      }
    } catch (e, stackTrace) {
      LoggerService.error('Failed to toggle favorite', e, stackTrace);
      rethrow;
    }
  }

  @override
  Future<bool> isFavorite(Question question) async {
    try {
      return await localDataSource.isFavorite(question.id);
    } catch (e, stackTrace) {
      LoggerService.error('Failed to check favorite', e, stackTrace);
      return false;
    }
  }
}
