import 'package:shared_preferences/shared_preferences.dart';
import '../models/user_stats_dto.dart';

abstract class StatsLocalDataSource {
  Future<UserStatsDto?> getStats();
  Future<void> saveStats(UserStatsDto stats);
  Future<void> clearStats();
}

class StatsLocalDataSourceImpl implements StatsLocalDataSource {
  static const String _keyStats = 'user_stats';
  SharedPreferences? _prefs;

  Future<SharedPreferences> get _preferences async {
    _prefs ??= await SharedPreferences.getInstance();
    return _prefs!;
  }

  @override
  Future<UserStatsDto?> getStats() async {
    try {
      final prefs = await _preferences;
      final jsonString = prefs.getString(_keyStats);

      if (jsonString == null || jsonString.isEmpty) {
        return null;
      }

      return UserStatsDto.fromJsonString(jsonString);
    } catch (e) {
      return null;
    }
  }

  @override
  Future<void> saveStats(UserStatsDto stats) async {
    try {
      final prefs = await _preferences;
      await prefs.setString(_keyStats, stats.toJsonString());
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<void> clearStats() async {
    try {
      final prefs = await _preferences;
      await prefs.remove(_keyStats);
    } catch (e) {
      rethrow;
    }
  }
}

