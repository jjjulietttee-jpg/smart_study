import '../entities/question.dart';
import '../entities/subject.dart';
import '../entities/difficulty.dart';

abstract class QuestionRepository {
  Future<List<Question>> getQuestions(
    SubjectType subject,
    int level,
    DifficultyLevel difficulty,
  );
}

