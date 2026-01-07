import '../entities/question.dart';
import '../entities/subject.dart';

abstract class QuestionRepository {
  Future<List<Question>> getQuestions(SubjectType subject);
}

