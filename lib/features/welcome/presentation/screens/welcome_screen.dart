import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_fonts.dart';
import '../../../../core/shared/widgets/primary_button.dart';
import '../../../../core/navigation/data/constants/navigation_constants.dart';
import '../../../../core/bloc/bloc_providers.dart' as bloc_providers;
import '../../data/constants/welcome_constants.dart';
import '../cubit/welcome_cubit.dart';
import '../cubit/welcome_state.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => bloc_providers.getIt<WelcomeCubit>(),
      child: const _WelcomeScreenContent(),
    );
  }
}

class _WelcomeScreenContent extends StatefulWidget {
  const _WelcomeScreenContent();

  @override
  State<_WelcomeScreenContent> createState() => _WelcomeScreenContentState();
}

class _WelcomeScreenContentState extends State<_WelcomeScreenContent> {
  final _nameController = TextEditingController();
  final _focusNode = FocusNode();

  @override
  void dispose() {
    _nameController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  Future<void> _handleContinue() async {
    _focusNode.unfocus();
    final cubit = context.read<WelcomeCubit>();
    await cubit.saveName(_nameController.text);

    if (!mounted) return;

    final state = context.read<WelcomeCubit>().state;
    if (!state.isLoading && state.error == null) {
      context.go(NavigationConstants.home);
    }
  }

  @override
  Widget build(BuildContext context) {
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
          child: BlocConsumer<WelcomeCubit, WelcomeState>(
            listener: (context, state) {
              if (state.error != null) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(state.error!),
                    backgroundColor: AppColors.errorRed,
                  ),
                );
              }
            },
            builder: (context, state) {
              return Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: WelcomeConstants.horizontalPadding,
                ),
                child: Column(
                  children: [
                    const SizedBox(height: WelcomeConstants.topPadding * 2),
                    Container(
                      padding: const EdgeInsets.all(
                        WelcomeConstants.iconContainerPadding,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.mathPrimary.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(
                          WelcomeConstants.iconContainerBorderRadius,
                        ),
                      ),
                      child: const Icon(
                        Icons.school,
                        color: AppColors.mathPrimary,
                        size: WelcomeConstants.iconSize,
                      ),
                    ),
                    const SizedBox(height: WelcomeConstants.spacingBetweenElements),
                    Text(
                      'Welcome to Smart Study',
                      style: AppFonts.displayLarge.copyWith(
                        color: AppColors.textPrimary,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: WelcomeConstants.spacingBetweenElements / 2),
                    Text(
                      'Enter your name to get started',
                      style: AppFonts.bodyLarge.copyWith(
                        color: AppColors.textSecondary,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.all(WelcomeConstants.cardPadding),
                      decoration: BoxDecoration(
                        color: AppColors.cardBg,
                        borderRadius: BorderRadius.circular(
                          WelcomeConstants.cardBorderRadius,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.mathPrimary.withOpacity(0.1),
                            blurRadius: 20,
                            offset: const Offset(0, 10),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Your Name',
                            style: AppFonts.headlineMedium.copyWith(
                              color: AppColors.textPrimary,
                            ),
                          ),
                          const SizedBox(height: WelcomeConstants.spacingBetweenElements / 2),
                          TextField(
                            controller: _nameController,
                            focusNode: _focusNode,
                            maxLength: WelcomeConstants.maxNameLength,
                            decoration: InputDecoration(
                              hintText: 'Enter your name',
                              hintStyle: AppFonts.bodyMedium.copyWith(
                                color: AppColors.textLight,
                              ),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(
                                  WelcomeConstants.inputBorderRadius,
                                ),
                                borderSide: BorderSide(
                                  color: AppColors.greyLight,
                                ),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(
                                  WelcomeConstants.inputBorderRadius,
                                ),
                                borderSide: BorderSide(
                                  color: AppColors.greyLight,
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(
                                  WelcomeConstants.inputBorderRadius,
                                ),
                                borderSide: const BorderSide(
                                  color: AppColors.mathPrimary,
                                  width: 2,
                                ),
                              ),
                              contentPadding: const EdgeInsets.all(
                                WelcomeConstants.inputPadding,
                              ),
                              counterText: '',
                            ),
                            style: AppFonts.bodyLarge.copyWith(
                              color: AppColors.textPrimary,
                            ),
                            textCapitalization: TextCapitalization.words,
                            onChanged: (value) {
                              context.read<WelcomeCubit>().updateName(value);
                            },
                            onSubmitted: (_) {
                              if (state.isValid && !state.isLoading) {
                                _handleContinue();
                              }
                            },
                          ),
                          const SizedBox(height: WelcomeConstants.spacingBetweenElements),
                          BlocBuilder<WelcomeCubit, WelcomeState>(
                            builder: (context, state) {
                              return PrimaryButton(
                                text: 'Continue',
                                backgroundColor: AppColors.mathPrimary,
                                isLoading: state.isLoading,
                                onPressed: state.isValid && !state.isLoading
                                    ? _handleContinue
                                    : null,
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: WelcomeConstants.topPadding * 2),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
