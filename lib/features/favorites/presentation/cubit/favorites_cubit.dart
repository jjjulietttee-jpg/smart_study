import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/repositories/favorites_repository.dart';
import '../../../quiz/domain/entities/question.dart';
import '../../../../core/services/logger_service.dart';
import 'favorites_state.dart';

class FavoritesCubit extends Cubit<FavoritesState> {
  final FavoritesRepository favoritesRepository;

  FavoritesCubit({required this.favoritesRepository})
      : super(const FavoritesState()) {
    loadFavorites();
  }

  Future<void> loadFavorites() async {
    emit(state.copyWith(isLoading: true, clearError: true));

    try {
      final favorites = await favoritesRepository.getFavoriteQuestions();
      emit(
        state.copyWith(
          favoriteQuestions: favorites,
          isLoading: false,
        ),
      );
    } catch (e, stackTrace) {
      LoggerService.error('Failed to load favorites', e, stackTrace);
      emit(
        state.copyWith(
          isLoading: false,
          error: e.toString(),
        ),
      );
    }
  }

  Future<void> toggleFavorite(Question question) async {
    try {
      await favoritesRepository.toggleFavorite(question);
      await loadFavorites();
    } catch (e, stackTrace) {
      LoggerService.error('Failed to toggle favorite', e, stackTrace);
      emit(
        state.copyWith(
          error: 'Failed to update favorite',
        ),
      );
    }
  }

  Future<bool> isFavorite(Question question) async {
    try {
      return await favoritesRepository.isFavorite(question);
    } catch (e, stackTrace) {
      LoggerService.error('Failed to check favorite', e, stackTrace);
      return false;
    }
  }
}
