import 'package:equatable/equatable.dart';
import '../../../quiz/domain/entities/subject.dart';

class SubjectStats extends Equatable {
  final SubjectType subject;
  final int lessonsCompleted;
  final int questionsAnswered;
  final int correctAnswers;
  final int totalQuestions;
  final int bestScore;
  final int attempts;

  const SubjectStats({
    required this.subject,
    this.lessonsCompleted = 0,
    this.questionsAnswered = 0,
    this.correctAnswers = 0,
    this.totalQuestions = 0,
    this.bestScore = 0,
    this.attempts = 0,
  });

  double get accuracy {
    if (questionsAnswered == 0) return 0.0;
    return correctAnswers / questionsAnswered;
  }

  int get percentage => (accuracy * 100).round();

  SubjectStats copyWith({
    SubjectType? subject,
    int? lessonsCompleted,
    int? questionsAnswered,
    int? correctAnswers,
    int? totalQuestions,
    int? bestScore,
    int? attempts,
  }) {
    return SubjectStats(
      subject: subject ?? this.subject,
      lessonsCompleted: lessonsCompleted ?? this.lessonsCompleted,
      questionsAnswered: questionsAnswered ?? this.questionsAnswered,
      correctAnswers: correctAnswers ?? this.correctAnswers,
      totalQuestions: totalQuestions ?? this.totalQuestions,
      bestScore: bestScore ?? this.bestScore,
      attempts: attempts ?? this.attempts,
    );
  }

  @override
  List<Object> get props => [
    subject,
    lessonsCompleted,
    questionsAnswered,
    correctAnswers,
    totalQuestions,
    bestScore,
    attempts,
  ];
}

class UserStats extends Equatable {
  final String name;
  final int totalLessonsCompleted;
  final int totalQuestionsAnswered;
  final int totalCorrectAnswers;
  final int studySessions;
  final int studyStreak;
  final DateTime? lastStudyDate;
  final List<SubjectStats> subjectStats;

  const UserStats({
    this.name = 'Student',
    this.totalLessonsCompleted = 0,
    this.totalQuestionsAnswered = 0,
    this.totalCorrectAnswers = 0,
    this.studySessions = 0,
    this.studyStreak = 0,
    this.lastStudyDate,
    this.subjectStats = const [],
  });

  double get overallAccuracy {
    if (totalQuestionsAnswered == 0) return 0.0;
    return totalCorrectAnswers / totalQuestionsAnswered;
  }

  int get overallPercentage => (overallAccuracy * 100).round();

  UserStats copyWith({
    String? name,
    int? totalLessonsCompleted,
    int? totalQuestionsAnswered,
    int? totalCorrectAnswers,
    int? studySessions,
    int? studyStreak,
    DateTime? lastStudyDate,
    List<SubjectStats>? subjectStats,
  }) {
    return UserStats(
      name: name ?? this.name,
      totalLessonsCompleted:
          totalLessonsCompleted ?? this.totalLessonsCompleted,
      totalQuestionsAnswered:
          totalQuestionsAnswered ?? this.totalQuestionsAnswered,
      totalCorrectAnswers: totalCorrectAnswers ?? this.totalCorrectAnswers,
      studySessions: studySessions ?? this.studySessions,
      studyStreak: studyStreak ?? this.studyStreak,
      lastStudyDate: lastStudyDate ?? this.lastStudyDate,
      subjectStats: subjectStats ?? this.subjectStats,
    );
  }

  SubjectType? get bestSubject {
    if (subjectStats.isEmpty) return null;
    SubjectType? best;
    int maxScore = 0;
    for (final stat in subjectStats) {
      if (stat.bestScore > maxScore) {
        maxScore = stat.bestScore;
        best = stat.subject;
      }
    }
    return best;
  }

  @override
  List<Object?> get props => [
        name,
        totalLessonsCompleted,
        totalQuestionsAnswered,
        totalCorrectAnswers,
        studySessions,
        studyStreak,
        lastStudyDate,
        subjectStats,
      ];
}
