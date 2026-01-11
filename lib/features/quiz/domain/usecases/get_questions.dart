import 'dart:math';
import '../entities/question.dart';
import '../entities/subject.dart';
import '../entities/difficulty.dart';
import '../repositories/question_repository.dart';

class GetQuestions {
  final QuestionRepository repository;
  final Random _random = Random();

  GetQuestions(this.repository);

  Future<List<Question>> call(
    SubjectType subject,
    int level,
    DifficultyLevel difficulty,
  ) async {
    final questions = await repository.getQuestions(subject, level, difficulty);
    final targetCount = difficulty.questionCount;

    // Если вопросов достаточно, возвращаем их
    if (questions.length >= targetCount) {
      final shuffled = List<Question>.from(questions)..shuffle(_random);
      return shuffled.take(targetCount).toList();
    }

    // Если вопросов недостаточно, возвращаем все что есть
    return questions;
  }
}

