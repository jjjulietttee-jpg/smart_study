import 'package:equatable/equatable.dart';

class Level extends Equatable {
  final int number;
  final String name;
  final String description;

  const Level({
    required this.number,
    required this.name,
    required this.description,
  });

  @override
  List<Object> get props => [number, name, description];

  static const int minLevel = 1;
  static const int maxLevel = 5;
  
  static List<Level> getDefaultLevels() {
    return List.generate(maxLevel, (index) {
      final levelNumber = index + 1;
      return Level(
        number: levelNumber,
        name: 'Level $levelNumber',
        description: _getLevelDescription(levelNumber),
      );
    });
  }

  static String _getLevelDescription(int level) {
    switch (level) {
      case 1:
        return 'Introduction to basics';
      case 2:
        return 'Building fundamentals';
      case 3:
        return 'Intermediate concepts';
      case 4:
        return 'Advanced topics';
      case 5:
        return 'Master level';
      default:
        return 'Level $level';
    }
  }
}
