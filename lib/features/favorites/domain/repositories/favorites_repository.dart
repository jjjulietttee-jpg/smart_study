import '../../../quiz/domain/entities/question.dart';

abstract class FavoritesRepository {
  Future<List<Question>> getFavoriteQuestions();
  Future<void> toggleFavorite(Question question);
  Future<bool> isFavorite(Question question);
}
