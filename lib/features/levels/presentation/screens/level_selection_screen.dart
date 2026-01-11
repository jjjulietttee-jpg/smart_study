import 'dart:math';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_fonts.dart';
import '../../../../core/navigation/data/constants/navigation_constants.dart';
import '../../../../core/bloc/bloc_providers.dart' as bloc_providers;
import '../../../quiz/domain/entities/subject.dart';
import '../../../quiz/data/utils/subject_utils.dart';
import '../../../quiz/domain/entities/difficulty.dart';
import '../../../../core/services/level_progress_service.dart';
import '../../../../core/shared/widgets/primary_button.dart';
import '../../domain/entities/level.dart';
import '../widgets/level_card.dart';

class LevelSelectionScreen extends StatefulWidget {
  final String subject;

  const LevelSelectionScreen({
    super.key,
    required this.subject,
  });

  @override
  State<LevelSelectionScreen> createState() => _LevelSelectionScreenState();
}

class _LevelSelectionScreenState extends State<LevelSelectionScreen> {
  late final SubjectType subjectType;
  late final LevelProgressService _levelProgressService;
  final Map<int, bool> _unlockedLevels = {};
  final Map<int, bool> _completedLevels = {};
  bool _isLoading = true;
  bool _isSubjectCompleted = false;
  int _completedLevelsCount = 0;
  final Random _random = Random();

  @override
  void initState() {
    super.initState();
    subjectType = SubjectUtils.parseSubject(widget.subject);
    _levelProgressService = bloc_providers.getIt<LevelProgressService>();
    _loadLevels();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Перезагружаем уровни при возвращении на экран
    _loadLevels();
  }

  Future<void> _loadLevels() async {
    setState(() {
      _isLoading = true;
    });

    // Загружаем все уровни параллельно для ускорения
    final futures = <Future<void>>[];
    
    for (int level = 1; level <= 5; level++) {
      futures.add(_loadLevelData(level));
    }
    
    await Future.wait(futures);

    // Проверяем, полностью ли пройден предмет
    final isCompleted = await _levelProgressService.isSubjectCompleted(subjectType);
    final completedCount = await _levelProgressService.getCompletedLevelsCount(subjectType);

    setState(() {
      _isSubjectCompleted = isCompleted;
      _completedLevelsCount = completedCount;
      _isLoading = false;
    });
  }

  Future<void> _loadLevelData(int level) async {
    // Проверяем разблокировку
    final isUnlocked = await _levelProgressService.isLevelUnlocked(
      subjectType,
      level,
    );
    _unlockedLevels[level] = isUnlocked;
    
    // Проверяем завершенность уровня (любая сложность)
    bool isCompleted = false;
    for (final difficulty in DifficultyLevel.values) {
      final completed = await _levelProgressService.isLevelCompleted(
        subjectType,
        level,
        difficulty,
      );
      if (completed) {
        isCompleted = true;
        break;
      }
    }
    _completedLevels[level] = isCompleted;
  }

  void _onLevelTap(int level, {bool isReview = false}) {
    if (_unlockedLevels[level] == false && !isReview) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Complete previous levels to unlock this one'),
          duration: Duration(seconds: 2),
        ),
      );
      return;
    }

    final reviewParam = isReview ? '?review=true' : '';
    context.push(
      '${NavigationConstants.quiz}/${widget.subject}/$level$reviewParam',
    );
  }

  void _onRepeatSubject() {
    // Повторяем предмет с первого уровня
    _onLevelTap(1, isReview: true);
  }

  void _onRandomLevel() {
    // Выбираем случайный уровень из пройденных
    final completedLevels = <int>[];
    for (int level = 1; level <= 5; level++) {
      if (_completedLevels[level] == true) {
        completedLevels.add(level);
      }
    }
    
    if (completedLevels.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('No completed levels available'),
          duration: Duration(seconds: 2),
        ),
      );
      return;
    }

    final randomLevel = completedLevels[_random.nextInt(completedLevels.length)];
    _onLevelTap(randomLevel, isReview: true);
  }

  void _onReviewDifficult() {
    // Пока просто повторяем последний уровень (можно расширить логику)
    final lastLevel = _completedLevelsCount > 0 ? _completedLevelsCount : 1;
    _onLevelTap(lastLevel, isReview: true);
  }

  @override
  Widget build(BuildContext context) {
    final subjectColor = SubjectUtils.getSubjectColor(subjectType);
    final levels = Level.getDefaultLevels();

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              AppColors.scaffoldBgGradientStart,
              AppColors.scaffoldBgGradientEnd,
            ],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 24),
                Row(
                  children: [
                    IconButton(
                      icon: const Icon(
                        Icons.arrow_back,
                        color: AppColors.textPrimary,
                      ),
                      onPressed: () {
                        if (context.canPop()) {
                          context.pop();
                        } else {
                          context.go(NavigationConstants.home);
                        }
                      },
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            SubjectUtils.getSubjectName(subjectType),
                            style: AppFonts.displayMedium.copyWith(
                              color: AppColors.textPrimary,
                            ),
                          ),
                          Text(
                            'Choose a level',
                            style: AppFonts.bodyMedium.copyWith(
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                if (_isLoading)
                  const Expanded(
                    child: Center(child: CircularProgressIndicator()),
                  )
                else
                  Expanded(
                    child: ListView(
                      padding: const EdgeInsets.only(bottom: 24),
                      children: [
                        // Блок прогресса предмета
                        if (_isSubjectCompleted)
                          _buildSubjectCompletedCard(subjectColor)
                        else
                          _buildProgressCard(subjectColor),
                        const SizedBox(height: 24),
                        
                        // Блок повторения (только для полностью пройденного предмета)
                        if (_isSubjectCompleted) ...[
                          _buildReviewSection(subjectColor),
                          const SizedBox(height: 24),
                        ],
                        
                        // Список уровней
                        Text(
                          'Levels',
                          style: AppFonts.headlineSmall.copyWith(
                            color: AppColors.textPrimary,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 16),
                        ...levels.map((level) {
                          final isUnlocked = _unlockedLevels[level.number] ?? false;
                          final isCompleted = _completedLevels[level.number] ?? false;
                          
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 16),
                            child: LevelCard(
                              level: level,
                              subjectColor: subjectColor,
                              isUnlocked: isUnlocked,
                              isCompleted: isCompleted,
                              onTap: () => _onLevelTap(level.number),
                            ),
                          );
                        }),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildProgressCard(Color subjectColor) {
    final percentage = (_completedLevelsCount / 5 * 100).round();
    
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.cardBg,
        borderRadius: BorderRadius.circular(20),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            subjectColor.withOpacity(0.1),
            subjectColor.withOpacity(0.05),
          ],
        ),
        boxShadow: [
          BoxShadow(
            color: subjectColor.withOpacity(0.2),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.trending_up,
                color: subjectColor,
                size: 24,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Progress',
                      style: AppFonts.headlineSmall.copyWith(
                        color: AppColors.textPrimary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      '$percentage% Complete',
                      style: AppFonts.bodyMedium.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                '$_completedLevelsCount / 5',
                style: AppFonts.headlineMedium.copyWith(
                  color: subjectColor,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: _completedLevelsCount / 5,
              minHeight: 12,
              backgroundColor: AppColors.greyMedium,
              valueColor: AlwaysStoppedAnimation<Color>(subjectColor),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSubjectCompletedCard(Color subjectColor) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.cardBg,
        borderRadius: BorderRadius.circular(20),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColors.successGreen.withOpacity(0.15),
            AppColors.successGreen.withOpacity(0.05),
          ],
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.successGreen.withOpacity(0.3),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.successGreen.withOpacity(0.2),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.check_circle,
              color: AppColors.successGreen,
              size: 32,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Subject Completed!',
                  style: AppFonts.headlineSmall.copyWith(
                    color: AppColors.textPrimary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'All 5 levels completed',
                  style: AppFonts.bodyMedium.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          Text(
            '100%',
            style: AppFonts.headlineLarge.copyWith(
              color: AppColors.successGreen,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildReviewSection(Color subjectColor) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Review',
          style: AppFonts.headlineSmall.copyWith(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 16),
        PrimaryButton(
          text: 'Repeat Subject',
          backgroundColor: subjectColor,
          onPressed: _onRepeatSubject,
        ),
        const SizedBox(height: 12),
        PrimaryButton(
          text: 'Random Level',
          backgroundColor: subjectColor.withOpacity(0.8),
          onPressed: _onRandomLevel,
        ),
        const SizedBox(height: 12),
        PrimaryButton(
          text: 'Review Difficult Questions',
          backgroundColor: subjectColor.withOpacity(0.6),
          onPressed: _onReviewDifficult,
        ),
      ],
    );
  }
}
