import 'package:equatable/equatable.dart';

class WelcomeState extends Equatable {
  final String name;
  final bool isLoading;
  final String? error;

  const WelcomeState({
    this.name = '',
    this.isLoading = false,
    this.error,
  });

  bool get isValid => name.trim().length >= WelcomeState.minNameLength;

  static const int minNameLength = 2;

  WelcomeState copyWith({
    String? name,
    bool? isLoading,
    String? error,
    bool clearError = false,
  }) {
    return WelcomeState(
      name: name ?? this.name,
      isLoading: isLoading ?? this.isLoading,
      error: clearError ? null : (error ?? this.error),
    );
  }

  @override
  List<Object?> get props => [name, isLoading, error];
}
