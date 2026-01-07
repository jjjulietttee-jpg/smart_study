import 'dart:convert';
import '../../domain/entities/user_stats.dart';
import '../../../quiz/domain/entities/subject.dart';

class UserStatsDto {
  final String name;
  final int totalLessonsCompleted;
  final int totalQuestionsAnswered;
  final int totalCorrectAnswers;
  final int studySessions;
  final Map<String, Map<String, int>> subjectStats;

  const UserStatsDto({
    this.name = 'Student',
    this.totalLessonsCompleted = 0,
    this.totalQuestionsAnswered = 0,
    this.totalCorrectAnswers = 0,
    this.studySessions = 0,
    this.subjectStats = const {},
  });

  UserStats toEntity() {
    final statsList = SubjectType.values.map((subject) {
      final subjectKey = subject.name;
      final stats = subjectStats[subjectKey] ?? {};

      return SubjectStats(
        subject: subject,
        lessonsCompleted: stats['lessonsCompleted'] ?? 0,
        questionsAnswered: stats['questionsAnswered'] ?? 0,
        correctAnswers: stats['correctAnswers'] ?? 0,
        totalQuestions: stats['totalQuestions'] ?? 0,
      );
    }).toList();

    return UserStats(
      name: name,
      totalLessonsCompleted: totalLessonsCompleted,
      totalQuestionsAnswered: totalQuestionsAnswered,
      totalCorrectAnswers: totalCorrectAnswers,
      studySessions: studySessions,
      subjectStats: statsList,
    );
  }

  static UserStatsDto fromEntity(UserStats stats) {
    final Map<String, Map<String, int>> subjectStatsMap = {};

    for (final subjectStat in stats.subjectStats) {
      subjectStatsMap[subjectStat.subject.name] = {
        'lessonsCompleted': subjectStat.lessonsCompleted,
        'questionsAnswered': subjectStat.questionsAnswered,
        'correctAnswers': subjectStat.correctAnswers,
        'totalQuestions': subjectStat.totalQuestions,
      };
    }

    return UserStatsDto(
      name: stats.name,
      totalLessonsCompleted: stats.totalLessonsCompleted,
      totalQuestionsAnswered: stats.totalQuestionsAnswered,
      totalCorrectAnswers: stats.totalCorrectAnswers,
      studySessions: stats.studySessions,
      subjectStats: subjectStatsMap,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'totalLessonsCompleted': totalLessonsCompleted,
      'totalQuestionsAnswered': totalQuestionsAnswered,
      'totalCorrectAnswers': totalCorrectAnswers,
      'studySessions': studySessions,
      'subjectStats': subjectStats,
    };
  }

  factory UserStatsDto.fromJson(Map<String, dynamic> json) {
    return UserStatsDto(
      name: json['name'] as String? ?? 'Student',
      totalLessonsCompleted: json['totalLessonsCompleted'] as int? ?? 0,
      totalQuestionsAnswered: json['totalQuestionsAnswered'] as int? ?? 0,
      totalCorrectAnswers: json['totalCorrectAnswers'] as int? ?? 0,
      studySessions: json['studySessions'] as int? ?? 0,
      subjectStats: (json['subjectStats'] as Map<String, dynamic>?)
              ?.map((key, value) => MapEntry(
                    key,
                    Map<String, int>.from(value as Map),
                  )) ??
          {},
    );
  }

  String toJsonString() => jsonEncode(toJson());

  factory UserStatsDto.fromJsonString(String jsonString) =>
      UserStatsDto.fromJson(jsonDecode(jsonString));
}

