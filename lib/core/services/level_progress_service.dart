import 'package:shared_preferences/shared_preferences.dart';
import '../../../features/quiz/domain/entities/subject.dart';
import '../../../features/quiz/domain/entities/difficulty.dart';
import 'logger_service.dart';

class LevelProgressService {
  static const String _keyPrefix = 'level_progress_';
  static const String _unlockedPrefix = 'level_unlocked_';

  SharedPreferences? _prefs;

  Future<SharedPreferences> get _preferences async {
    try {
      _prefs ??= await SharedPreferences.getInstance();
      return _prefs!;
    } catch (e, stackTrace) {
      LoggerService.error('Failed to get SharedPreferences', e, stackTrace);
      rethrow;
    }
  }

  String _getKey(SubjectType subject, int level, DifficultyLevel difficulty) {
    return '${_keyPrefix}${subject.name}_${level}_${difficulty.name}';
  }

  String _getUnlockedKey(SubjectType subject, int level) {
    return '${_unlockedPrefix}${subject.name}_$level';
  }

  Future<bool> isLevelUnlocked(SubjectType subject, int level) async {
    try {
      if (level == 1) return true; // First level is always unlocked

      final prefs = await _preferences;
      final unlockedKey = _getUnlockedKey(subject, level);
      final isUnlocked = prefs.getBool(unlockedKey) ?? false;

      // Also check if previous level is completed (any difficulty)
      if (!isUnlocked && level > 1) {
        bool prevLevelCompleted = false;
        // Проверяем все сложности предыдущего уровня
        for (final difficulty in DifficultyLevel.values) {
          final completed = await isLevelCompleted(
            subject,
            level - 1,
            difficulty,
          );
          if (completed) {
            prevLevelCompleted = true;
            break;
          }
        }
        if (prevLevelCompleted) {
          await unlockLevel(subject, level);
          return true;
        }
      }

      return isUnlocked;
    } catch (e, stackTrace) {
      LoggerService.error('Failed to check if level is unlocked', e, stackTrace);
      return level == 1; // First level is always unlocked
    }
  }

  Future<void> unlockLevel(SubjectType subject, int level) async {
    try {
      final prefs = await _preferences;
      final unlockedKey = _getUnlockedKey(subject, level);
      await prefs.setBool(unlockedKey, true);
    } catch (e, stackTrace) {
      LoggerService.error('Failed to unlock level', e, stackTrace);
    }
  }

  Future<bool> isLevelCompleted(
    SubjectType subject,
    int level,
    DifficultyLevel difficulty,
  ) async {
    try {
      final prefs = await _preferences;
      final key = _getKey(subject, level, difficulty);
      return prefs.getBool(key) ?? false;
    } catch (e, stackTrace) {
      LoggerService.error('Failed to check if level is completed', e, stackTrace);
      return false;
    }
  }

  Future<void> completeLevel(
    SubjectType subject,
    int level,
    DifficultyLevel difficulty,
  ) async {
    try {
      final prefs = await _preferences;
      final key = _getKey(subject, level, difficulty);
      await prefs.setBool(key, true);

      // Unlock next level after completing current level (any difficulty)
      if (level < 5) {
        await unlockLevel(subject, level + 1);
      }
    } catch (e, stackTrace) {
      LoggerService.error('Failed to complete level', e, stackTrace);
    }
  }

  Future<Map<int, bool>> getCompletedLevels(
    SubjectType subject,
    DifficultyLevel difficulty,
  ) async {
    try {
      final prefs = await _preferences;
      final completedLevels = <int, bool>{};

      for (int level = 1; level <= 5; level++) {
        final key = _getKey(subject, level, difficulty);
        completedLevels[level] = prefs.getBool(key) ?? false;
      }

      return completedLevels;
    } catch (e, stackTrace) {
      LoggerService.error('Failed to get completed levels', e, stackTrace);
      return {};
    }
  }

  Future<bool> isSubjectCompleted(SubjectType subject) async {
    try {
      // Предмет считается пройденным, если все 5 уровней завершены
      for (int level = 1; level <= 5; level++) {
        bool levelCompleted = false;
        // Проверяем все сложности уровня
        for (final difficulty in DifficultyLevel.values) {
          final completed = await isLevelCompleted(subject, level, difficulty);
          if (completed) {
            levelCompleted = true;
            break;
          }
        }
        // Если хотя бы один уровень не пройден, предмет не завершен
        if (!levelCompleted) {
          return false;
        }
      }
      return true;
    } catch (e, stackTrace) {
      LoggerService.error('Failed to check if subject is completed', e, stackTrace);
      return false;
    }
  }

  Future<int> getCompletedLevelsCount(SubjectType subject) async {
    try {
      int count = 0;
      for (int level = 1; level <= 5; level++) {
        bool levelCompleted = false;
        for (final difficulty in DifficultyLevel.values) {
          final completed = await isLevelCompleted(subject, level, difficulty);
          if (completed) {
            levelCompleted = true;
            break;
          }
        }
        if (levelCompleted) {
          count++;
        }
      }
      return count;
    } catch (e, stackTrace) {
      LoggerService.error('Failed to get completed levels count', e, stackTrace);
      return 0;
    }
  }

  Future<void> resetProgress(SubjectType subject) async {
    try {
      final prefs = await _preferences;
      final keys = prefs.getKeys();

      for (final key in keys) {
        if (key.startsWith('${_keyPrefix}${subject.name}_') ||
            key.startsWith('${_unlockedPrefix}${subject.name}_')) {
          await prefs.remove(key);
        }
      }

      // Re-unlock first level
      await unlockLevel(subject, 1);
    } catch (e, stackTrace) {
      LoggerService.error('Failed to reset progress', e, stackTrace);
    }
  }
}
