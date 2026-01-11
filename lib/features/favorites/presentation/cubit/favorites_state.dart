import 'package:equatable/equatable.dart';
import '../../../quiz/domain/entities/question.dart';

class FavoritesState extends Equatable {
  final List<Question> favoriteQuestions;
  final bool isLoading;
  final String? error;

  const FavoritesState({
    this.favoriteQuestions = const [],
    this.isLoading = false,
    this.error,
  });

  FavoritesState copyWith({
    List<Question>? favoriteQuestions,
    bool? isLoading,
    String? error,
    bool clearError = false,
  }) {
    return FavoritesState(
      favoriteQuestions: favoriteQuestions ?? this.favoriteQuestions,
      isLoading: isLoading ?? this.isLoading,
      error: clearError ? null : (error ?? this.error),
    );
  }

  @override
  List<Object?> get props => [favoriteQuestions, isLoading, error];
}
