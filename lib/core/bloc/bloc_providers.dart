import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:talker_flutter/talker_flutter.dart';

import '../navigation/presentation/cubit/navigation_cubit.dart';
import '../navigation/presentation/widgets/app_router.dart';
import '../navigation/data/constants/navigation_constants.dart';
import '../../features/quiz/data/datasources/question_local_datasource.dart';
import '../../features/quiz/data/repositories/question_repository_impl.dart';
import '../../features/quiz/domain/repositories/question_repository.dart';
import '../../features/quiz/domain/usecases/get_questions.dart';
import '../../features/quiz/presentation/bloc/quiz_bloc.dart';
import '../../features/profile/data/datasources/stats_local_datasource.dart';
import '../../features/profile/data/repositories/stats_repository_impl.dart';
import '../../features/profile/domain/repositories/stats_repository.dart';
import '../../features/profile/presentation/cubit/profile_cubit.dart';
import '../../features/welcome/presentation/cubit/welcome_cubit.dart';
import '../../features/favorites/data/datasources/favorites_local_datasource.dart';
import '../../features/favorites/data/repositories/favorites_repository_impl.dart';
import '../../features/favorites/domain/repositories/favorites_repository.dart';
import '../../features/favorites/presentation/cubit/favorites_cubit.dart';
import '../services/lesson_progress_service.dart';
import '../services/level_progress_service.dart';

final GetIt getIt = GetIt.instance;

class BlocProviders {
  BlocProviders._();

  static void setup() {
    _registerTalker();
    _registerNavigationCubit();
    _registerLessonProgressService();
    _registerLevelProgressService();
    _registerQuizDependencies();
    _registerProfileDependencies();
    _registerQuizBloc();
    _registerProfileCubit();
    _registerWelcomeCubit();
    _registerFavoritesDependencies();
    _registerFavoritesCubit();
  }

  static void _registerLevelProgressService() {
    getIt.registerLazySingleton<LevelProgressService>(
      () => LevelProgressService(),
    );
  }

  static void _registerLessonProgressService() {
    getIt.registerLazySingleton<LessonProgressService>(
      () => LessonProgressService(),
    );
  }

  static void _registerTalker() {
    getIt.registerLazySingleton<Talker>(
      () => TalkerFlutter.init(settings: TalkerSettings(enabled: true)),
    );
  }

  static void _registerNavigationCubit() {
    getIt.registerFactoryParam<NavigationCubit, String, bool>(
      (currentLocation, isDark) => NavigationCubit(
        currentLocation: currentLocation,
        isDark: isDark,
        progressService: getIt<LessonProgressService>(),
        statsRepository: getIt<StatsRepository>(),
      ),
    );
  }

  static void _registerQuizDependencies() {
    getIt.registerLazySingleton<QuestionLocalDataSource>(
      () => QuestionLocalDataSourceImpl(),
    );

    getIt.registerLazySingleton<QuestionRepository>(
      () => QuestionRepositoryImpl(
        localDataSource: getIt<QuestionLocalDataSource>(),
      ),
    );

    getIt.registerLazySingleton<GetQuestions>(
      () => GetQuestions(getIt<QuestionRepository>()),
    );
  }

  static void _registerProfileDependencies() {
    getIt.registerLazySingleton<StatsLocalDataSource>(
      () => StatsLocalDataSourceImpl(),
    );

    getIt.registerLazySingleton<StatsRepository>(
      () => StatsRepositoryImpl(
        localDataSource: getIt<StatsLocalDataSource>(),
      ),
    );
  }

  static void _registerQuizBloc() {
    getIt.registerFactory<QuizBloc>(
      () => QuizBloc(
        getQuestions: getIt<GetQuestions>(),
        statsRepository: getIt<StatsRepository>(),
        progressService: getIt<LessonProgressService>(),
        levelProgressService: getIt<LevelProgressService>(),
      ),
    );
  }

  static void _registerProfileCubit() {
    getIt.registerLazySingleton<ProfileCubit>(
      () => ProfileCubit(
        statsRepository: getIt<StatsRepository>(),
      ),
    );
  }

  static void _registerWelcomeCubit() {
    getIt.registerFactory<WelcomeCubit>(
      () => WelcomeCubit(
        statsRepository: getIt<StatsRepository>(),
      ),
    );
  }

  static void _registerFavoritesDependencies() {
    getIt.registerLazySingleton<FavoritesLocalDataSource>(
      () => FavoritesLocalDataSourceImpl(),
    );

    getIt.registerLazySingleton<FavoritesRepository>(
      () => FavoritesRepositoryImpl(
        localDataSource: getIt<FavoritesLocalDataSource>(),
        questionRepository: getIt<QuestionRepository>(),
      ),
    );
  }

  static void _registerFavoritesCubit() {
    getIt.registerLazySingleton<FavoritesCubit>(
      () => FavoritesCubit(
        favoritesRepository: getIt<FavoritesRepository>(),
      ),
    );
  }

  static Widget wrapWithProviders({
    required BuildContext context,
    required Widget child,
  }) {
    final brightness = MediaQuery.platformBrightnessOf(context);
    final isDark = brightness == Brightness.dark;

    String currentLocation;
    try {
      currentLocation =
          AppRouter.router.routerDelegate.currentConfiguration.uri.path;
      if (currentLocation.isEmpty) {
        currentLocation = NavigationConstants.home;
      }
    } catch (_) {
      currentLocation = NavigationConstants.home;
    }

    return MultiBlocProvider(
      providers: [
        BlocProvider<NavigationCubit>(
          create: (_) =>
              getIt<NavigationCubit>(param1: currentLocation, param2: isDark),
        ),
        BlocProvider<QuizBloc>(
          create: (_) => getIt<QuizBloc>(),
        ),
        BlocProvider<ProfileCubit>(
          create: (_) => getIt<ProfileCubit>(),
        ),
        BlocProvider<FavoritesCubit>(
          create: (_) => getIt<FavoritesCubit>(),
        ),
      ],
      child: child,
    );
  }
}

