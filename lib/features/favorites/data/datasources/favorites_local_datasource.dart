import 'package:shared_preferences/shared_preferences.dart';
import '../../../../core/services/logger_service.dart';

abstract class FavoritesLocalDataSource {
  Future<List<String>> getFavoriteQuestionIds();
  Future<void> addFavorite(String questionId);
  Future<void> removeFavorite(String questionId);
  Future<bool> isFavorite(String questionId);
}

class FavoritesLocalDataSourceImpl implements FavoritesLocalDataSource {
  static const String _keyFavorites = 'favorite_question_ids';
  SharedPreferences? _prefs;

  Future<SharedPreferences> get _preferences async {
    _prefs ??= await SharedPreferences.getInstance();
    return _prefs!;
  }

  @override
  Future<List<String>> getFavoriteQuestionIds() async {
    try {
      final prefs = await _preferences;
      return prefs.getStringList(_keyFavorites) ?? [];
    } catch (e, stackTrace) {
      LoggerService.error('Failed to get favorites', e, stackTrace);
      return [];
    }
  }

  @override
  Future<void> addFavorite(String questionId) async {
    try {
      final prefs = await _preferences;
      final favorites = await getFavoriteQuestionIds();
      if (!favorites.contains(questionId)) {
        favorites.add(questionId);
        await prefs.setStringList(_keyFavorites, favorites);
      }
    } catch (e, stackTrace) {
      LoggerService.error('Failed to add favorite', e, stackTrace);
      rethrow;
    }
  }

  @override
  Future<void> removeFavorite(String questionId) async {
    try {
      final prefs = await _preferences;
      final favorites = await getFavoriteQuestionIds();
      favorites.remove(questionId);
      await prefs.setStringList(_keyFavorites, favorites);
    } catch (e, stackTrace) {
      LoggerService.error('Failed to remove favorite', e, stackTrace);
      rethrow;
    }
  }

  @override
  Future<bool> isFavorite(String questionId) async {
    try {
      final favorites = await getFavoriteQuestionIds();
      return favorites.contains(questionId);
    } catch (e, stackTrace) {
      LoggerService.error('Failed to check favorite', e, stackTrace);
      return false;
    }
  }
}
