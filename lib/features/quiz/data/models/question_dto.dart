import '../../domain/entities/question.dart';
import '../../domain/entities/subject.dart';

class QuestionDto {
  final String id;
  final String text;
  final List<String> options;
  final int correctAnswerIndex;
  final String subject;

  const QuestionDto({
    required this.id,
    required this.text,
    required this.options,
    required this.correctAnswerIndex,
    required this.subject,
  });

  Question toEntity() {
    return Question(
      id: id,
      text: text,
      options: options,
      correctAnswerIndex: correctAnswerIndex,
      subject: _parseSubject(subject),
    );
  }

  SubjectType _parseSubject(String subject) {
    switch (subject.toLowerCase()) {
      case 'math':
        return SubjectType.math;
      case 'physics':
        return SubjectType.physics;
      case 'chemistry':
        return SubjectType.chemistry;
      default:
        return SubjectType.math;
    }
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'text': text,
      'options': options,
      'correctAnswerIndex': correctAnswerIndex,
      'subject': subject,
    };
  }

  factory QuestionDto.fromJson(Map<String, dynamic> json) {
    return QuestionDto(
      id: json['id'] as String,
      text: json['text'] as String,
      options: (json['options'] as List).cast<String>(),
      correctAnswerIndex: json['correctAnswerIndex'] as int,
      subject: json['subject'] as String,
    );
  }
}
