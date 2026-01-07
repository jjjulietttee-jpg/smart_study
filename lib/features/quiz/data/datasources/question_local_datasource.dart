import '../models/question_dto.dart';
import '../../domain/entities/subject.dart';

abstract class QuestionLocalDataSource {
  Future<List<QuestionDto>> getQuestions(SubjectType subject);
}

class QuestionLocalDataSourceImpl implements QuestionLocalDataSource {
  @override
  Future<List<QuestionDto>> getQuestions(SubjectType subject) async {
    await Future.delayed(const Duration(milliseconds: 300));

    final subjectString = subject.name;
    final questions = _questionsData[subjectString] ?? [];

    return questions.map((q) => QuestionDto.fromJson(q)).toList();
  }

  static final Map<String, List<Map<String, dynamic>>> _questionsData = {
    'math': [
      {
        'id': 'math_1',
        'text': 'What is 2 + 2?',
        'options': ['3', '4', '5', '6'],
        'correctAnswerIndex': 1,
        'subject': 'math',
      },
      {
        'id': 'math_2',
        'text': 'What is 5 × 3?',
        'options': ['10', '15', '20', '25'],
        'correctAnswerIndex': 1,
        'subject': 'math',
      },
      {
        'id': 'math_3',
        'text': 'What is the square root of 16?',
        'options': ['2', '4', '6', '8'],
        'correctAnswerIndex': 1,
        'subject': 'math',
      },
      {
        'id': 'math_4',
        'text': 'What is 10 - 7?',
        'options': ['2', '3', '4', '5'],
        'correctAnswerIndex': 1,
        'subject': 'math',
      },
      {
        'id': 'math_5',
        'text': 'What is 12 ÷ 3?',
        'options': ['2', '3', '4', '6'],
        'correctAnswerIndex': 2,
        'subject': 'math',
      },
    ],
    'physics': [
      {
        'id': 'physics_1',
        'text': 'What is the unit of force?',
        'options': ['Newton', 'Joule', 'Watt', 'Pascal'],
        'correctAnswerIndex': 0,
        'subject': 'physics',
      },
      {
        'id': 'physics_2',
        'text': 'What is the speed of light in vacuum?',
        'options': [
          '300,000 km/s',
          '150,000 km/s',
          '450,000 km/s',
          '200,000 km/s'
        ],
        'correctAnswerIndex': 0,
        'subject': 'physics',
      },
      {
        'id': 'physics_3',
        'text': 'What does E = mc² represent?',
        'options': [
          "Newton's law",
          "Einstein's mass-energy equivalence",
          "Ohm's law",
          "Pascal's principle"
        ],
        'correctAnswerIndex': 1,
        'subject': 'physics',
      },
      {
        'id': 'physics_4',
        'text': 'What is acceleration?',
        'options': [
          'Rate of change of velocity',
          'Rate of change of distance',
          'Rate of change of mass',
          'Rate of change of time'
        ],
        'correctAnswerIndex': 0,
        'subject': 'physics',
      },
      {
        'id': 'physics_5',
        'text': 'What is the formula for kinetic energy?',
        'options': ['mgh', '½mv²', 'F=ma', 'PV=nRT'],
        'correctAnswerIndex': 1,
        'subject': 'physics',
      },
    ],
    'chemistry': [
      {
        'id': 'chemistry_1',
        'text': 'What is the chemical formula for water?',
        'options': ['H₂O', 'CO₂', 'O₂', 'H₂'],
        'correctAnswerIndex': 0,
        'subject': 'chemistry',
      },
      {
        'id': 'chemistry_2',
        'text': 'What is the atomic number of carbon?',
        'options': ['4', '6', '8', '12'],
        'correctAnswerIndex': 1,
        'subject': 'chemistry',
      },
      {
        'id': 'chemistry_3',
        'text': 'What does pH measure?',
        'options': [
          'Temperature',
          'Acidity or basicity',
          'Pressure',
          'Volume'
        ],
        'correctAnswerIndex': 1,
        'subject': 'chemistry',
      },
      {
        'id': 'chemistry_4',
        'text': 'What is the most abundant gas in Earth\'s atmosphere?',
        'options': ['Oxygen', 'Carbon dioxide', 'Nitrogen', 'Argon'],
        'correctAnswerIndex': 2,
        'subject': 'chemistry',
      },
      {
        'id': 'chemistry_5',
        'text': 'What is NaCl?',
        'options': ['Sodium chloride', 'Sodium carbonate', 'Sodium sulfate', 'Sodium nitrate'],
        'correctAnswerIndex': 0,
        'subject': 'chemistry',
      },
    ],
  };
}

