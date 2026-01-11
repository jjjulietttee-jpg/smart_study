import '../models/question_dto.dart';
import '../../domain/entities/subject.dart';
import '../../domain/entities/difficulty.dart';

abstract class QuestionLocalDataSource {
  Future<List<QuestionDto>> getQuestions(
    SubjectType subject,
    int level,
    DifficultyLevel difficulty,
  );
}

class QuestionLocalDataSourceImpl implements QuestionLocalDataSource {
  @override
  Future<List<QuestionDto>> getQuestions(
    SubjectType subject,
    int level,
    DifficultyLevel difficulty,
  ) async {
    // Убираем задержку для ускорения загрузки
    // await Future.delayed(const Duration(milliseconds: 300));

    final subjectString = subject.name;
    final allQuestions = _questionsData[subjectString] ?? [];

    // Распределяем вопросы по уровням и сложности
    // Вопросы могут переиспользоваться на разных уровнях для создания ощущения большого контента
    final questionsByDifficulty = allQuestions.where((q) {
      return _parseDifficulty(q['difficulty'] as String? ?? 'medium') == difficulty;
    }).toList();

    if (questionsByDifficulty.isEmpty) {
      return [];
    }

    // Гарантируем, что каждый уровень получает вопросы
    // Используем циклическое распределение для равномерного покрытия
    final questionsForLevel = <Map<String, dynamic>>[];
    
    // Сортируем вопросы для стабильного распределения
    final sortedQuestions = List<Map<String, dynamic>>.from(questionsByDifficulty)
      ..sort((a, b) => (a['id'] as String).compareTo(b['id'] as String));
    
    // Гарантируем, что каждый уровень получает все доступные вопросы
    // Переиспользование вопросов на разных уровнях создаёт ощущение большого контента
    // Каждый уровень гарантированно получает минимум 3 вопроса (если они есть)
    questionsForLevel.addAll(sortedQuestions);

    // Возвращаем вопросы с уникальным ID для уровня
    return questionsForLevel
        .map((q) {
          final dto = QuestionDto.fromJson(q);
          return QuestionDto(
            id: '${dto.id}_l${level}_${difficulty.name}',
            text: dto.text,
            options: dto.options,
            correctAnswerIndex: dto.correctAnswerIndex,
            subject: dto.subject,
            level: level,
            difficulty: dto.difficulty,
          );
        })
        .toList();
  }

  DifficultyLevel _parseDifficulty(String difficulty) {
    switch (difficulty.toLowerCase()) {
      case 'easy':
        return DifficultyLevel.easy;
      case 'medium':
        return DifficultyLevel.medium;
      case 'hard':
        return DifficultyLevel.hard;
      default:
        return DifficultyLevel.medium;
    }
  }

  static final Map<String, List<Map<String, dynamic>>> _questionsData = {
    'math': [
      {
        'id': 'math_1',
        'text': 'What is 2 + 2?',
        'options': ['3', '4', '5', '6'],
        'correctAnswerIndex': 1,
        'subject': 'math',
        'difficulty': 'easy',
      },
      {
        'id': 'math_2',
        'text': 'What is 5 × 3?',
        'options': ['10', '15', '20', '25'],
        'correctAnswerIndex': 1,
        'subject': 'math',
        'difficulty': 'easy',
      },
      {
        'id': 'math_3',
        'text': 'What is the square root of 16?',
        'options': ['2', '4', '6', '8'],
        'correctAnswerIndex': 1,
        'subject': 'math',
        'difficulty': 'medium',
      },
      {
        'id': 'math_4',
        'text': 'What is 10 - 7?',
        'options': ['2', '3', '4', '5'],
        'correctAnswerIndex': 1,
        'subject': 'math',
        'difficulty': 'easy',
      },
      {
        'id': 'math_5',
        'text': 'What is 12 ÷ 3?',
        'options': ['2', '3', '4', '6'],
        'correctAnswerIndex': 2,
        'subject': 'math',
        'difficulty': 'medium',
      },
      {
        'id': 'math_6',
        'text': 'Solve for x: 2x + 5 = 13',
        'options': ['x = 3', 'x = 4', 'x = 5', 'x = 6'],
        'correctAnswerIndex': 1,
        'subject': 'math',
        'difficulty': 'hard',
      },
      {
        'id': 'math_7',
        'text': 'What is the derivative of x²?',
        'options': ['x', '2x', 'x²', '2x²'],
        'correctAnswerIndex': 1,
        'subject': 'math',
        'difficulty': 'hard',
      },
    ],
    'physics': [
      {
        'id': 'physics_1',
        'text': 'What is the unit of force?',
        'options': ['Newton', 'Joule', 'Watt', 'Pascal'],
        'correctAnswerIndex': 0,
        'subject': 'physics',
        'difficulty': 'easy',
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
        'difficulty': 'medium',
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
        'difficulty': 'medium',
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
        'difficulty': 'easy',
      },
      {
        'id': 'physics_5',
        'text': 'What is the formula for kinetic energy?',
        'options': ['mgh', '½mv²', 'F=ma', 'PV=nRT'],
        'correctAnswerIndex': 1,
        'subject': 'physics',
        'difficulty': 'medium',
      },
      {
        'id': 'physics_6',
        'text': 'What is the uncertainty principle?',
        'options': [
          "Heisenberg's principle",
          "Einstein's principle",
          "Newton's principle",
          "Maxwell's principle"
        ],
        'correctAnswerIndex': 0,
        'subject': 'physics',
        'difficulty': 'hard',
      },
      {
        'id': 'physics_7',
        'text': 'What is the formula for gravitational force?',
        'options': ['F = ma', 'F = G(m₁m₂)/r²', 'F = qE', 'F = kx'],
        'correctAnswerIndex': 1,
        'subject': 'physics',
        'difficulty': 'hard',
      },
    ],
    'chemistry': [
      {
        'id': 'chemistry_1',
        'text': 'What is the chemical formula for water?',
        'options': ['H₂O', 'CO₂', 'O₂', 'H₂'],
        'correctAnswerIndex': 0,
        'subject': 'chemistry',
        'difficulty': 'easy',
      },
      {
        'id': 'chemistry_2',
        'text': 'What is the atomic number of carbon?',
        'options': ['4', '6', '8', '12'],
        'correctAnswerIndex': 1,
        'subject': 'chemistry',
        'difficulty': 'easy',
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
        'difficulty': 'medium',
      },
      {
        'id': 'chemistry_4',
        'text': 'What is the most abundant gas in Earth\'s atmosphere?',
        'options': ['Oxygen', 'Carbon dioxide', 'Nitrogen', 'Argon'],
        'correctAnswerIndex': 2,
        'subject': 'chemistry',
        'difficulty': 'medium',
      },
      {
        'id': 'chemistry_5',
        'text': 'What is NaCl?',
        'options': ['Sodium chloride', 'Sodium carbonate', 'Sodium sulfate', 'Sodium nitrate'],
        'correctAnswerIndex': 0,
        'subject': 'chemistry',
        'difficulty': 'easy',
      },
      {
        'id': 'chemistry_6',
        'text': 'What is the electron configuration of neon?',
        'options': ['1s²2s²2p⁶', '1s²2s²2p⁴', '1s²2s²2p⁵', '1s²2s²2p⁷'],
        'correctAnswerIndex': 0,
        'subject': 'chemistry',
        'difficulty': 'hard',
      },
      {
        'id': 'chemistry_7',
        'text': 'What is the molecular geometry of CO₂?',
        'options': ['Linear', 'Tetrahedral', 'Trigonal planar', 'Bent'],
        'correctAnswerIndex': 0,
        'subject': 'chemistry',
        'difficulty': 'hard',
      },
    ],
    'biology': [
      {
        'id': 'biology_1',
        'text': 'What is the basic unit of life?',
        'options': ['Tissue', 'Cell', 'Organ', 'Organism'],
        'correctAnswerIndex': 1,
        'subject': 'biology',
        'difficulty': 'easy',
      },
      {
        'id': 'biology_2',
        'text': 'What do plants need for photosynthesis?',
        'options': ['Water and oxygen', 'Water and carbon dioxide', 'Oxygen and glucose', 'Glucose and carbon dioxide'],
        'correctAnswerIndex': 1,
        'subject': 'biology',
        'difficulty': 'easy',
      },
      {
        'id': 'biology_3',
        'text': 'How many chambers does a human heart have?',
        'options': ['2', '3', '4', '5'],
        'correctAnswerIndex': 2,
        'subject': 'biology',
        'difficulty': 'easy',
      },
      {
        'id': 'biology_4',
        'text': 'What is the largest organ in the human body?',
        'options': ['Liver', 'Brain', 'Skin', 'Lungs'],
        'correctAnswerIndex': 2,
        'subject': 'biology',
        'difficulty': 'easy',
      },
      {
        'id': 'biology_5',
        'text': 'What type of blood cells carry oxygen?',
        'options': ['White blood cells', 'Red blood cells', 'Platelets', 'Plasma cells'],
        'correctAnswerIndex': 1,
        'subject': 'biology',
        'difficulty': 'easy',
      },
      {
        'id': 'biology_6',
        'text': 'What is DNA?',
        'options': ['Deoxyribonucleic acid', 'Ribonucleic acid', 'Protein', 'Carbohydrate'],
        'correctAnswerIndex': 0,
        'subject': 'biology',
        'difficulty': 'medium',
      },
      {
        'id': 'biology_7',
        'text': 'What is the function of mitochondria?',
        'options': ['Protein synthesis', 'Energy production', 'Waste removal', 'Cell division'],
        'correctAnswerIndex': 1,
        'subject': 'biology',
        'difficulty': 'medium',
      },
      {
        'id': 'biology_8',
        'text': 'What is the process by which plants make their own food?',
        'options': ['Respiration', 'Photosynthesis', 'Digestion', 'Circulation'],
        'correctAnswerIndex': 1,
        'subject': 'biology',
        'difficulty': 'medium',
      },
      {
        'id': 'biology_9',
        'text': 'Which system in the body helps fight infections?',
        'options': ['Circulatory system', 'Immune system', 'Digestive system', 'Nervous system'],
        'correctAnswerIndex': 1,
        'subject': 'biology',
        'difficulty': 'medium',
      },
      {
        'id': 'biology_10',
        'text': 'What is the process of cell division called?',
        'options': ['Mitosis', 'Meiosis', 'Photosynthesis', 'Respiration'],
        'correctAnswerIndex': 0,
        'subject': 'biology',
        'difficulty': 'medium',
      },
      {
        'id': 'biology_11',
        'text': 'What is the genetic material that carries hereditary information?',
        'options': ['RNA', 'DNA', 'Protein', 'Lipid'],
        'correctAnswerIndex': 1,
        'subject': 'biology',
        'difficulty': 'medium',
      },
      {
        'id': 'biology_12',
        'text': 'What is the role of chlorophyll in plants?',
        'options': ['Absorb water', 'Absorb sunlight', 'Produce oxygen', 'Store nutrients'],
        'correctAnswerIndex': 1,
        'subject': 'biology',
        'difficulty': 'hard',
      },
      {
        'id': 'biology_13',
        'text': 'What is natural selection?',
        'options': [
          'Process where organisms choose their traits',
          'Process where favorable traits become more common',
          'Process where all organisms survive',
          'Process where organisms adapt instantly'
        ],
        'correctAnswerIndex': 1,
        'subject': 'biology',
        'difficulty': 'hard',
      },
      {
        'id': 'biology_14',
        'text': 'What is the difference between mitosis and meiosis?',
        'options': [
          'Mitosis produces identical cells, meiosis produces diverse cells',
          'Meiosis produces identical cells, mitosis produces diverse cells',
          'Both produce identical cells',
          'Both produce diverse cells'
        ],
        'correctAnswerIndex': 0,
        'subject': 'biology',
        'difficulty': 'hard',
      },
      {
        'id': 'biology_15',
        'text': 'What is an ecosystem?',
        'options': [
          'A single organism',
          'A community of living organisms and their environment',
          'Only plants in an area',
          'Only animals in an area'
        ],
        'correctAnswerIndex': 1,
        'subject': 'biology',
        'difficulty': 'hard',
      },
      {
        'id': 'biology_16',
        'text': 'What is the role of the nervous system?',
        'options': [
          'Transport nutrients',
          'Control and coordinate body functions',
          'Break down food',
          'Produce hormones'
        ],
        'correctAnswerIndex': 1,
        'subject': 'biology',
        'difficulty': 'hard',
      },
      {
        'id': 'biology_17',
        'text': 'What is homeostasis?',
        'options': [
          'Maintaining constant internal conditions',
          'Growing larger',
          'Reproducing',
          'Moving from place to place'
        ],
        'correctAnswerIndex': 0,
        'subject': 'biology',
        'difficulty': 'hard',
      },
      {
        'id': 'biology_18',
        'text': 'What are chromosomes made of?',
        'options': ['DNA and proteins', 'RNA only', 'Proteins only', 'Carbohydrates'],
        'correctAnswerIndex': 0,
        'subject': 'biology',
        'difficulty': 'hard',
      },
    ],
    'geography': [
      {
        'id': 'geography_1',
        'text': 'What is the capital of France?',
        'options': ['London', 'Berlin', 'Paris', 'Madrid'],
        'correctAnswerIndex': 2,
        'subject': 'geography',
        'difficulty': 'easy',
      },
      {
        'id': 'geography_2',
        'text': 'Which is the largest continent?',
        'options': ['Africa', 'Asia', 'North America', 'Europe'],
        'correctAnswerIndex': 1,
        'subject': 'geography',
        'difficulty': 'easy',
      },
      {
        'id': 'geography_3',
        'text': 'What is the capital of Japan?',
        'options': ['Seoul', 'Beijing', 'Tokyo', 'Bangkok'],
        'correctAnswerIndex': 2,
        'subject': 'geography',
        'difficulty': 'easy',
      },
      {
        'id': 'geography_4',
        'text': 'Which ocean is the largest?',
        'options': ['Atlantic', 'Indian', 'Arctic', 'Pacific'],
        'correctAnswerIndex': 3,
        'subject': 'geography',
        'difficulty': 'easy',
      },
      {
        'id': 'geography_5',
        'text': 'What is the longest river in the world?',
        'options': ['Amazon', 'Nile', 'Mississippi', 'Yangtze'],
        'correctAnswerIndex': 1,
        'subject': 'geography',
        'difficulty': 'easy',
      },
      {
        'id': 'geography_6',
        'text': 'What is the highest mountain in the world?',
        'options': ['K2', 'Mount Everest', 'Kilimanjaro', 'Mount McKinley'],
        'correctAnswerIndex': 1,
        'subject': 'geography',
        'difficulty': 'easy',
      },
      {
        'id': 'geography_7',
        'text': 'Which continent is the Sahara Desert located in?',
        'options': ['Asia', 'Africa', 'Australia', 'South America'],
        'correctAnswerIndex': 1,
        'subject': 'geography',
        'difficulty': 'medium',
      },
      {
        'id': 'geography_8',
        'text': 'What is the capital of Australia?',
        'options': ['Sydney', 'Melbourne', 'Canberra', 'Brisbane'],
        'correctAnswerIndex': 2,
        'subject': 'geography',
        'difficulty': 'medium',
      },
      {
        'id': 'geography_9',
        'text': 'Which country has the most time zones?',
        'options': ['Russia', 'United States', 'China', 'Canada'],
        'correctAnswerIndex': 0,
        'subject': 'geography',
        'difficulty': 'medium',
      },
      {
        'id': 'geography_10',
        'text': 'What is the smallest country in the world?',
        'options': ['Monaco', 'Vatican City', 'San Marino', 'Liechtenstein'],
        'correctAnswerIndex': 1,
        'subject': 'geography',
        'difficulty': 'medium',
      },
      {
        'id': 'geography_11',
        'text': 'Which climate zone is located near the equator?',
        'options': ['Polar', 'Temperate', 'Tropical', 'Desert'],
        'correctAnswerIndex': 2,
        'subject': 'geography',
        'difficulty': 'medium',
      },
      {
        'id': 'geography_12',
        'text': 'What is the largest desert in the world?',
        'options': ['Sahara', 'Arabian', 'Gobi', 'Antarctic'],
        'correctAnswerIndex': 3,
        'subject': 'geography',
        'difficulty': 'medium',
      },
      {
        'id': 'geography_13',
        'text': 'Which river flows through Egypt?',
        'options': ['Tigris', 'Nile', 'Euphrates', 'Jordan'],
        'correctAnswerIndex': 1,
        'subject': 'geography',
        'difficulty': 'hard',
      },
      {
        'id': 'geography_14',
        'text': 'What is the Ring of Fire?',
        'options': [
          'A mountain range',
          'A zone of earthquakes and volcanoes around the Pacific',
          'A desert region',
          'A river system'
        ],
        'correctAnswerIndex': 1,
        'subject': 'geography',
        'difficulty': 'hard',
      },
      {
        'id': 'geography_15',
        'text': 'Which mountain range separates Europe and Asia?',
        'options': ['Alps', 'Himalayas', 'Urals', 'Andes'],
        'correctAnswerIndex': 2,
        'subject': 'geography',
        'difficulty': 'hard',
      },
      {
        'id': 'geography_16',
        'text': 'What is the capital of Brazil?',
        'options': ['São Paulo', 'Rio de Janeiro', 'Brasília', 'Buenos Aires'],
        'correctAnswerIndex': 2,
        'subject': 'geography',
        'difficulty': 'hard',
      },
      {
        'id': 'geography_17',
        'text': 'Which country is home to Mount Kilimanjaro?',
        'options': ['Kenya', 'Ethiopia', 'Tanzania', 'Uganda'],
        'correctAnswerIndex': 2,
        'subject': 'geography',
        'difficulty': 'hard',
      },
      {
        'id': 'geography_18',
        'text': 'What is the deepest ocean trench?',
        'options': ['Puerto Rico Trench', 'Java Trench', 'Mariana Trench', 'Tonga Trench'],
        'correctAnswerIndex': 2,
        'subject': 'geography',
        'difficulty': 'hard',
      },
    ],
  };
}

