import 'package:equatable/equatable.dart';
import '../../domain/entities/user_stats.dart';
import '../../domain/entities/achievement.dart';

class ProfileState extends Equatable {
  final UserStats stats;
  final List<Achievement> achievements;
  final bool isLoading;
  final String? error;

  const ProfileState({
    required this.stats,
    this.achievements = const [],
    this.isLoading = false,
    this.error,
  });

  ProfileState copyWith({
    UserStats? stats,
    List<Achievement>? achievements,
    bool? isLoading,
    String? error,
    bool clearError = false,
  }) {
    return ProfileState(
      stats: stats ?? this.stats,
      achievements: achievements ?? this.achievements,
      isLoading: isLoading ?? this.isLoading,
      error: clearError ? null : (error ?? this.error),
    );
  }

  @override
  List<Object?> get props => [stats, achievements, isLoading, error];
}

