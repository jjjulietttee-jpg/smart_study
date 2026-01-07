import 'package:equatable/equatable.dart';
import '../../../quiz/domain/entities/subject.dart';

class SubjectStats extends Equatable {
  final SubjectType subject;
  final int lessonsCompleted;
  final int questionsAnswered;
  final int correctAnswers;
  final int totalQuestions;

  const SubjectStats({
    required this.subject,
    this.lessonsCompleted = 0,
    this.questionsAnswered = 0,
    this.correctAnswers = 0,
    this.totalQuestions = 0,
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
  }) {
    return SubjectStats(
      subject: subject ?? this.subject,
      lessonsCompleted: lessonsCompleted ?? this.lessonsCompleted,
      questionsAnswered: questionsAnswered ?? this.questionsAnswered,
      correctAnswers: correctAnswers ?? this.correctAnswers,
      totalQuestions: totalQuestions ?? this.totalQuestions,
    );
  }

  @override
  List<Object> get props => [
    subject,
    lessonsCompleted,
    questionsAnswered,
    correctAnswers,
    totalQuestions,
  ];
}

class UserStats extends Equatable {
  final String name;
  final int totalLessonsCompleted;
  final int totalQuestionsAnswered;
  final int totalCorrectAnswers;
  final int studySessions;
  final List<SubjectStats> subjectStats;

  const UserStats({
    this.name = 'Student',
    this.totalLessonsCompleted = 0,
    this.totalQuestionsAnswered = 0,
    this.totalCorrectAnswers = 0,
    this.studySessions = 0,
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
      subjectStats: subjectStats ?? this.subjectStats,
    );
  }

  @override
  List<Object> get props => [
        name,
        totalLessonsCompleted,
        totalQuestionsAnswered,
        totalCorrectAnswers,
        studySessions,
        subjectStats,
      ];
}
