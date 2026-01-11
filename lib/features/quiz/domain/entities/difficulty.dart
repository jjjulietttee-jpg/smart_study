enum DifficultyLevel {
  easy,
  medium,
  hard;

  int get questionCount {
    switch (this) {
      case DifficultyLevel.easy:
        return 3;
      case DifficultyLevel.medium:
        return 5;
      case DifficultyLevel.hard:
        return 7;
    }
  }

  double get scoreMultiplier {
    switch (this) {
      case DifficultyLevel.easy:
        return 1.0;
      case DifficultyLevel.medium:
        return 1.2;
      case DifficultyLevel.hard:
        return 1.5;
    }
  }

  String get displayName {
    switch (this) {
      case DifficultyLevel.easy:
        return 'Easy';
      case DifficultyLevel.medium:
        return 'Medium';
      case DifficultyLevel.hard:
        return 'Hard';
    }
  }
}
