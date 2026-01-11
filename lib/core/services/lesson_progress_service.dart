import 'package:shared_preferences/shared_preferences.dart';
import '../../features/quiz/domain/entities/subject.dart';
import 'models/last_lesson_progress.dart';
import 'logger_service.dart';

class LessonProgressService {
  static const String _keyLastSubject = 'last_lesson_subject';
  static const String _keyLastLevel = 'last_lesson_level';
  static const String _keyCurrentQuestionIndex = 'last_lesson_question_index';
  static const String _keyCorrectAnswers = 'last_lesson_correct_answers';
  static const String _keyTotalQuestions = 'last_lesson_total_questions';
  static const String _keyIsCompleted = 'last_lesson_completed';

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

  Future<void> saveLastLesson({
    required SubjectType subject,
    required int level,
    required int currentQuestionIndex,
    required int correctAnswers,
    required int totalQuestions,
    bool isCompleted = false,
  }) async {
    try {
      final prefs = await _preferences;
      await prefs.setString(_keyLastSubject, subject.name);
      await prefs.setInt(_keyLastLevel, level);
      await prefs.setInt(_keyCurrentQuestionIndex, currentQuestionIndex);
      await prefs.setInt(_keyCorrectAnswers, correctAnswers);
      await prefs.setInt(_keyTotalQuestions, totalQuestions);
      await prefs.setBool(_keyIsCompleted, isCompleted);
    } catch (e, stackTrace) {
      LoggerService.error('Failed to save last lesson progress', e, stackTrace);
      rethrow;
    }
  }

  Future<LastLessonProgress?> getLastLesson() async {
    final prefs = await _preferences;
    final subjectName = prefs.getString(_keyLastSubject);
    
    if (subjectName == null) {
      return null;
    }

    try {
      final subject = SubjectType.values.byName(subjectName);
      return LastLessonProgress(
        subject: subject,
        level: prefs.getInt(_keyLastLevel) ?? 1,
        currentQuestionIndex: prefs.getInt(_keyCurrentQuestionIndex) ?? 0,
        correctAnswers: prefs.getInt(_keyCorrectAnswers) ?? 0,
        totalQuestions: prefs.getInt(_keyTotalQuestions) ?? 0,
        isCompleted: prefs.getBool(_keyIsCompleted) ?? false,
      );
    } catch (e, stackTrace) {
      LoggerService.error(
        'Failed to load last lesson progress',
        e,
        stackTrace,
      );
      return null;
    }
  }

  Future<void> clearLastLesson() async {
    try {
      final prefs = await _preferences;
      await prefs.remove(_keyLastSubject);
      await prefs.remove(_keyLastLevel);
      await prefs.remove(_keyCurrentQuestionIndex);
      await prefs.remove(_keyCorrectAnswers);
      await prefs.remove(_keyTotalQuestions);
      await prefs.remove(_keyIsCompleted);
    } catch (e, stackTrace) {
      LoggerService.error('Failed to clear last lesson progress', e, stackTrace);
      rethrow;
    }
  }

  Future<SubjectType?> getLastSubject() async {
    final prefs = await _preferences;
    final subjectName = prefs.getString(_keyLastSubject);
    if (subjectName == null) {
      return null;
    }
    try {
      return SubjectType.values.byName(subjectName);
    } catch (e, stackTrace) {
      LoggerService.error(
        'Failed to load last subject',
        e,
        stackTrace,
      );
      return null;
    }
  }
}

