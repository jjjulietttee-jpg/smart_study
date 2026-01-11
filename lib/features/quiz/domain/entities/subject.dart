import 'package:equatable/equatable.dart';

enum SubjectType { math, physics, chemistry, biology, geography }

class Subject extends Equatable {
  final SubjectType type;
  final String name;

  const Subject({
    required this.type,
    required this.name,
  });

  @override
  List<Object> get props => [type, name];
}

