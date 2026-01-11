import 'package:shared_preferences/shared_preferences.dart';
import '../services/logger_service.dart';

class StudyStreakService {
  static const String _keyLastStudyDate = 'last_study_date';
  static const String _keyStudyStreak = 'study_streak';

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

  Future<int> updateStreak() async {
    try {
      final prefs = await _preferences;
      final today = DateTime.now();
      final todayString = _dateToString(today);

      final lastStudyDateString = prefs.getString(_keyLastStudyDate);
      final currentStreak = prefs.getInt(_keyStudyStreak) ?? 0;

      if (lastStudyDateString == null) {
        await prefs.setString(_keyLastStudyDate, todayString);
        await prefs.setInt(_keyStudyStreak, 1);
        return 1;
      }

      final lastStudyDate = _stringToDate(lastStudyDateString);
      if (lastStudyDate == null) {
        await prefs.setString(_keyLastStudyDate, todayString);
        await prefs.setInt(_keyStudyStreak, 1);
        return 1;
      }

      final daysDifference = today.difference(lastStudyDate).inDays;

      if (daysDifference == 0) {
        return currentStreak;
      } else if (daysDifference == 1) {
        final newStreak = currentStreak + 1;
        await prefs.setString(_keyLastStudyDate, todayString);
        await prefs.setInt(_keyStudyStreak, newStreak);
        return newStreak;
      } else {
        await prefs.setString(_keyLastStudyDate, todayString);
        await prefs.setInt(_keyStudyStreak, 1);
        return 1;
      }
    } catch (e, stackTrace) {
      LoggerService.error('Failed to update study streak', e, stackTrace);
      rethrow;
    }
  }

  Future<int> getCurrentStreak() async {
    try {
      final prefs = await _preferences;
      final lastStudyDateString = prefs.getString(_keyLastStudyDate);
      
      if (lastStudyDateString == null) {
        return 0;
      }

      final lastStudyDate = _stringToDate(lastStudyDateString);
      if (lastStudyDate == null) {
        return 0;
      }

      final today = DateTime.now();
      final daysDifference = today.difference(lastStudyDate).inDays;

      if (daysDifference > 1) {
        return 0;
      }

      return prefs.getInt(_keyStudyStreak) ?? 0;
    } catch (e, stackTrace) {
      LoggerService.error('Failed to get study streak', e, stackTrace);
      return 0;
    }
  }

  Future<DateTime?> getLastStudyDate() async {
    try {
      final prefs = await _preferences;
      final lastStudyDateString = prefs.getString(_keyLastStudyDate);
      if (lastStudyDateString == null) {
        return null;
      }
      return _stringToDate(lastStudyDateString);
    } catch (e, stackTrace) {
      LoggerService.error('Failed to get last study date', e, stackTrace);
      return null;
    }
  }

  String _dateToString(DateTime date) {
    return '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
  }

  DateTime? _stringToDate(String dateString) {
    try {
      final parts = dateString.split('-');
      if (parts.length != 3) return null;
      return DateTime(
        int.parse(parts[0]),
        int.parse(parts[1]),
        int.parse(parts[2]),
      );
    } catch (e) {
      return null;
    }
  }
}
