import '../../domain/entities/question.dart';
import '../../domain/entities/subject.dart';
import '../../domain/entities/difficulty.dart';
import '../../domain/repositories/question_repository.dart';
import '../datasources/question_local_datasource.dart';

class QuestionRepositoryImpl implements QuestionRepository {
  final QuestionLocalDataSource localDataSource;

  QuestionRepositoryImpl({required this.localDataSource});

  @override
  Future<List<Question>> getQuestions(
    SubjectType subject,
    int level,
    DifficultyLevel difficulty,
  ) async {
    final dtos = await localDataSource.getQuestions(subject, level, difficulty);
    return dtos.map((dto) => dto.toEntity()).toList();
  }
}

