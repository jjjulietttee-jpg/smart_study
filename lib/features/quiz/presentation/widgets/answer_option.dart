import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';

enum AnswerState { normal, correct, incorrect, selected }

class AnswerOption extends StatelessWidget {
  final String text;
  final AnswerState state;
  final VoidCallback? onTap;

  const AnswerOption({
    super.key,
    required this.text,
    this.state = AnswerState.normal,
    this.onTap,
  });

  Color _getBackgroundColor() {
    switch (state) {
      case AnswerState.correct:
        return AppColors.successGreen;
      case AnswerState.incorrect:
        return AppColors.errorRed;
      case AnswerState.selected:
        return AppColors.mathPrimary.withOpacity(0.15);
      case AnswerState.normal:
        return AppColors.greyLight;
    }
  }

  Color _getTextColor() {
    switch (state) {
      case AnswerState.correct:
      case AnswerState.incorrect:
        return AppColors.white;
      case AnswerState.selected:
        return AppColors.mathPrimary;
      case AnswerState.normal:
        return AppColors.textPrimary;
    }
  }

  Color? _getBorderColor() {
    switch (state) {
      case AnswerState.correct:
        return AppColors.successGreen;
      case AnswerState.incorrect:
        return AppColors.errorRed;
      case AnswerState.selected:
        return AppColors.mathPrimary;
      case AnswerState.normal:
        return AppColors.greyMedium;
    }
  }

  Widget? _getTrailingIcon() {
    switch (state) {
      case AnswerState.correct:
        return const Icon(
          Icons.check_circle,
          color: AppColors.white,
        );
      case AnswerState.incorrect:
        return const Icon(
          Icons.cancel,
          color: AppColors.white,
        );
      default:
        return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    final isActive = state != AnswerState.normal;

    return Card(
      elevation: isActive ? 4 : 2,
      shadowColor: isActive ? _getBorderColor()!.withOpacity(0.3) : null,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(
          color: _getBorderColor()!,
          width: isActive ? 2.5 : 1.5,
        ),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16),
          splashColor: _getBorderColor()?.withOpacity(0.2),
          highlightColor: _getBorderColor()?.withOpacity(0.1),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              color: _getBackgroundColor(),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    text,
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
                      color: _getTextColor(),
                      letterSpacing: 0.2,
                    ),
                  ),
                ),
                if (_getTrailingIcon() != null) ...[
                  const SizedBox(width: 16),
                  _getTrailingIcon()!,
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

