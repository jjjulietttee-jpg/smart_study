import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/services/logger_service.dart';
import '../../../profile/domain/repositories/stats_repository.dart';
import 'welcome_state.dart';

class WelcomeCubit extends Cubit<WelcomeState> {
  final StatsRepository statsRepository;

  WelcomeCubit({required this.statsRepository}) : super(const WelcomeState());

  Future<void> saveName(String name) async {
    if (name.trim().length < WelcomeState.minNameLength) {
      emit(state.copyWith(error: 'Name must be at least 2 characters'));
      return;
    }

    emit(state.copyWith(isLoading: true, clearError: true));

    try {
      final currentStats = await statsRepository.getStats();
      final updatedStats = currentStats.copyWith(name: name.trim());

      await statsRepository.saveStats(updatedStats);

      emit(state.copyWith(isLoading: false));
    } catch (e, stackTrace) {
      LoggerService.error('Failed to save user name', e, stackTrace);
      emit(
        state.copyWith(
          isLoading: false,
          error: 'Failed to save name. Please try again.',
        ),
      );
    }
  }

  void updateName(String name) {
    emit(state.copyWith(name: name));
  }
}
