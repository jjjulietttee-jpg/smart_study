import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:talker_flutter/talker_flutter.dart';
import '../../../../features/home/presentation/screens/home_screen.dart';
import '../../../../features/quiz/presentation/screens/quiz_screen.dart';
import '../../../../features/results/presentation/screens/results_screen.dart';
import '../../../../features/profile/presentation/screens/profile_screen.dart';
import '../../../../features/welcome/presentation/screens/welcome_screen.dart';
import '../../../../features/favorites/presentation/screens/favorites_screen.dart';
import '../../../../features/levels/presentation/screens/level_selection_screen.dart';
import '../../../../features/profile/domain/repositories/stats_repository.dart';
import '../../../../core/bloc/bloc_providers.dart' as bloc_providers;
import '../../data/constants/navigation_constants.dart';
import '../../data/utils/page_transitions.dart';
import '../cubit/navigation_cubit.dart';
import 'bottom_navigation.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: NavigationConstants.welcome,
    observers: [TalkerRouteObserver(bloc_providers.getIt<Talker>())],
    redirect: (context, state) async {
      final location = state.uri.path;
      
      if (location == NavigationConstants.welcome) {
        try {
          final statsRepository = bloc_providers.getIt<StatsRepository>();
          final stats = await statsRepository.getStats();
          final hasUser = stats.name.isNotEmpty && stats.name != 'Student';
          
          if (hasUser) {
            return NavigationConstants.home;
          }
        } catch (_) {
          return null;
        }
      }
      
      return null;
    },
    routes: [
      GoRoute(
        path: NavigationConstants.welcome,
        pageBuilder: (context, state) => PageTransitions.fadeTransition(
          child: const WelcomeScreen(),
          state: state,
        ),
      ),
      ShellRoute(
        builder: (context, state, child) {
          return MainShell(child: child);
        },
        routes: [
          GoRoute(
            path: NavigationConstants.home,
            pageBuilder: (context, state) => PageTransitions.fadeTransition(
              child: const HomeScreen(),
              state: state,
            ),
          ),
          GoRoute(
            path: NavigationConstants.profile,
            pageBuilder: (context, state) => PageTransitions.fadeTransition(
              child: const ProfileScreen(),
              state: state,
            ),
          ),
          GoRoute(
            path: NavigationConstants.favorites,
            pageBuilder: (context, state) => PageTransitions.fadeTransition(
              child: const FavoritesScreen(),
              state: state,
            ),
          ),
        ],
      ),
      GoRoute(
        path: '${NavigationConstants.levels}/:subject',
        pageBuilder: (context, state) {
          final subject = state.pathParameters['subject'] ?? 'math';
          return PageTransitions.slideTransition(
            child: LevelSelectionScreen(subject: subject),
            state: state,
          );
        },
      ),
      GoRoute(
        path: '${NavigationConstants.quiz}/:subject/:level',
        pageBuilder: (context, state) {
          final subject = state.pathParameters['subject'] ?? 'math';
          final level = int.tryParse(state.pathParameters['level'] ?? '1') ?? 1;
          final difficulty = state.uri.queryParameters['difficulty'];
          final isReview = state.uri.queryParameters['review'] == 'true';
          return PageTransitions.slideTransition(
            child: QuizScreen(
              subject: subject,
              level: level,
              difficultyParam: difficulty,
              isReview: isReview,
            ),
            state: state,
          );
        },
      ),
      GoRoute(
        path: NavigationConstants.results,
        pageBuilder: (context, state) {
          final score = state.uri.queryParameters['score'];
          final total = state.uri.queryParameters['total'];
          final subject = state.uri.queryParameters['subject'] ?? 'math';
          final level = state.uri.queryParameters['level'];
          final difficulty = state.uri.queryParameters['difficulty'];
          final timeMs = state.uri.queryParameters['timeMs'];
          final isReview = state.uri.queryParameters['review'] == 'true';
          final elapsedTime = timeMs != null
              ? Duration(milliseconds: int.tryParse(timeMs) ?? 0)
              : null;
          return PageTransitions.fadeTransition(
            child: ResultsScreen(
              score: int.tryParse(score ?? '0') ?? 0,
              total: int.tryParse(total ?? '0') ?? 0,
              subject: subject,
              level: level != null ? int.tryParse(level) : null,
              difficulty: difficulty,
              elapsedTime: elapsedTime,
              isReview: isReview,
            ),
            state: state,
          );
        },
      ),
    ],
  );
}

class MainShell extends StatelessWidget {
  final Widget child;

  const MainShell({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return bloc_providers.BlocProviders.wrapWithProviders(
      context: context,
      child: _NavigationStateUpdater(child: child),
    );
  }
}

class _NavigationStateUpdater extends StatefulWidget {
  final Widget child;

  const _NavigationStateUpdater({required this.child});

  @override
  State<_NavigationStateUpdater> createState() =>
      _NavigationStateUpdaterState();
}

class _NavigationStateUpdaterState extends State<_NavigationStateUpdater> {
  String? _lastLocation;
  Brightness? _lastBrightness;

  void _updateNavigationState() {
    if (!mounted) return;

    final cubit = context.read<NavigationCubit>();
    final newLocation = GoRouterState.of(context).uri.path;
    final newBrightness = MediaQuery.platformBrightnessOf(context);
    final newIsDark = newBrightness == Brightness.dark;

    if (_lastLocation != newLocation) {
      cubit.updateCurrentRoute(newLocation);
      _lastLocation = newLocation;
    }
    if (_lastBrightness != newBrightness) {
      cubit.updateTheme(newIsDark);
      _lastBrightness = newBrightness;
    }
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _updateNavigationState();
    });

    AppRouter.router.routerDelegate.addListener(_onRouterChanged);
  }

  @override
  void dispose() {
    AppRouter.router.routerDelegate.removeListener(_onRouterChanged);
    super.dispose();
  }

  void _onRouterChanged() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _updateNavigationState();
      }
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final newBrightness = MediaQuery.platformBrightnessOf(context);

    if (_lastBrightness != newBrightness) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _updateNavigationState();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          widget.child,
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: SafeArea(
              child: CustomBottomNavigation(),
            ),
          ),
        ],
      ),
    );
  }
}
