import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:smart_study/features/quiz/domain/entities/subject.dart';

import '../../data/constants/bottom_navigation_constants.dart';
import '../../data/constants/navigation_constants.dart';
import '../utils/navigation_utils.dart';
import 'navigation_state.dart';
import '../../../../core/services/lesson_progress_service.dart';
import '../../../../features/profile/domain/repositories/stats_repository.dart';

class NavigationCubit extends Cubit<NavigationState> {
  final LessonProgressService _progressService;
  final StatsRepository _statsRepository;

  NavigationCubit({
    required String currentLocation,
    required bool isDark,
    required LessonProgressService progressService,
    required StatsRepository statsRepository,
  }) : _progressService = progressService,
       _statsRepository = statsRepository,
       super(
         NavigationState(
           currentIndex: NavigationUtils.getCurrentIndex(currentLocation),
           isDark: isDark,
         ),
       ) {
    // NavigationCubit инициализирован
  }

  final GlobalKey _containerKey = GlobalKey();
  RenderBox? _cachedBox;
  double? _cachedItemWidth;

  GlobalKey get containerKey => _containerKey;

  void updateCurrentRoute(String currentLocation) {
    final newIndex = NavigationUtils.getCurrentIndex(currentLocation);
    if (newIndex != state.currentIndex) {
      emit(state.copyWith(currentIndex: newIndex));
    }
  }

  void updateTheme(bool isDark) {
    if (isDark != state.isDark) {
      emit(state.copyWith(isDark: isDark));
    }
  }

  RenderBox? _getRenderBox() {
    if (_cachedBox != null) {
      final currentBox =
          _containerKey.currentContext?.findRenderObject() as RenderBox?;
      if (currentBox == _cachedBox) {
        return _cachedBox;
      }
    }
    _cachedBox = _containerKey.currentContext?.findRenderObject() as RenderBox?;
    _cachedItemWidth = null;
    return _cachedBox;
  }

  double _getItemWidth(RenderBox box) {
    if (_cachedItemWidth != null) {
      return _cachedItemWidth!;
    }
    _cachedItemWidth =
        box.size.width / BottomNavigationConstants.navigationItems.length;
    return _cachedItemWidth!;
  }

  void startDrag(Offset localPosition) {
    _cachedBox = null;
    _cachedItemWidth = null;
    emit(state.copyWith(isDragging: true, dragPosition: localPosition));
  }

  void updateDrag(Offset localPosition, Size containerSize) {
    final clampedPosition = Offset(
      localPosition.dx.clamp(0.0, containerSize.width),
      localPosition.dy.clamp(0.0, containerSize.height),
    );

    final box = _getRenderBox();
    int? targetIndex;
    if (box != null) {
      final itemWidth = _getItemWidth(box);
      targetIndex = (clampedPosition.dx / itemWidth).floor().clamp(
        0,
        BottomNavigationConstants.navigationItems.length - 1,
      );
    }

    emit(
      state.copyWith(dragPosition: clampedPosition, targetIndex: targetIndex),
    );
  }

  Future<void> endDrag(BuildContext context) async {
    if (state.targetIndex != null && state.targetIndex != state.currentIndex) {
      final targetRoute =
          BottomNavigationConstants.navigationItems[state.targetIndex!].route;
      await navigateToRoute(context, targetRoute);
    }

    emit(
      state.copyWith(
        isDragging: false,
        clearDragPosition: true,
        clearTargetIndex: true,
      ),
    );
  }

  void cancelDrag() {
    emit(
      state.copyWith(
        isDragging: false,
        clearDragPosition: true,
        clearTargetIndex: true,
      ),
    );
  }

  bool shouldShowIndicator(int index) {
    if (!state.isDragging || state.dragPosition == null) {
      return false;
    }

    final box = _getRenderBox();
    if (box == null) {
      return false;
    }

    final itemWidth = _getItemWidth(box);
    final itemStart = index * itemWidth;
    final itemEnd = (index + 1) * itemWidth;

    return state.dragPosition!.dx >= itemStart &&
        state.dragPosition!.dx < itemEnd;
  }

  Future<void> navigateToRoute(BuildContext context, String route) async {
    if (route == NavigationConstants.quiz) {
      // Сначала пытаемся получить полную информацию о последнем уроке
      final lastLesson = await _progressService.getLastLesson();

      if (lastLesson != null) {
        // Если урок не завершен и есть предмет и уровень, продолжаем урок
        if (!lastLesson.isCompleted) {
          context.go('${NavigationConstants.quiz}/${lastLesson.subject.name}/${lastLesson.level}');
          return;
        } else {
          // Если урок завершен, переходим к уровням следующего предмета
          final nextSubject = _getNextSubject(lastLesson.subject);
          await _progressService.clearLastLesson();
          context.go('${NavigationConstants.levels}/${nextSubject.name}');
          return;
        }
      }

      // Если нет сохраненного урока, переходим к уровням первого предмета
      final nextSubject = await _getNextUncompletedSubject();
      context.go('${NavigationConstants.levels}/${nextSubject.name}');
    } else {
      context.go(route);
    }
  }

  Future<SubjectType> _getNextUncompletedSubject() async {
    try {
      final stats = await _statsRepository.getStats();
      final subjects = SubjectType.values;

      SubjectType? lastCompletedSubject;
      int lastCompletedIndex = -1;

      for (final subjectStat in stats.subjectStats) {
        if (subjectStat.lessonsCompleted > 0) {
          final subjectIndex = subjects.indexOf(subjectStat.subject);
          if (subjectIndex > lastCompletedIndex) {
            lastCompletedIndex = subjectIndex;
            lastCompletedSubject = subjectStat.subject;
          }
        }
      }

      if (lastCompletedSubject != null) {
        // Если есть пройденные предметы, переходим к следующему
        return _getNextSubject(lastCompletedSubject);
      }

      // Если нет пройденных предметов, начинаем с первого
      return subjects.first;
    } catch (_) {
      // В случае ошибки начинаем с первого предмета
      return SubjectType.values.first;
    }
  }

  SubjectType _getNextSubject(SubjectType currentSubject) {
    final subjects = SubjectType.values;
    final currentIndex = subjects.indexOf(currentSubject);

    // Если это последний предмет, возвращаем первый (зацикливание)
    if (currentIndex == subjects.length - 1) {
      return subjects.first;
    }

    // Иначе возвращаем следующий
    return subjects[currentIndex + 1];
  }
}
