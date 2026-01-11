import '../../../quiz/domain/entities/subject.dart';

class HomeConstants {
  HomeConstants._();

  static const List<Subject> subjects = [
    Subject(type: SubjectType.math, name: 'Math'),
    Subject(type: SubjectType.physics, name: 'Physics'),
    Subject(type: SubjectType.chemistry, name: 'Chemistry'),
    Subject(type: SubjectType.biology, name: 'Biology'),
    Subject(type: SubjectType.geography, name: 'Geography'),
  ];

  static const double horizontalPadding = 20.0;
  static const double topPadding = 24.0;
  static const double headerHorizontalPadding = 24.0;
  static const double headerVerticalPadding = 32.0;
  static const double iconPadding = 12.0;
  static const double iconSize = 32.0;
  static const double iconContainerBorderRadius = 16.0;
  static const double spacingBetweenIconAndText = 16.0;
  static const double spacingBetweenTitleAndSubtitle = 4.0;
  static const double subjectCardSpacing = 16.0;
}

