import '../entities/question.dart';
import '../entities/subject.dart';
import '../repositories/question_repository.dart';

class GetQuestions {
  final QuestionRepository repository;

  GetQuestions(this.repository);

  Future<List<Question>> call(SubjectType subject) async {
    return repository.getQuestions(subject);
  }
}

