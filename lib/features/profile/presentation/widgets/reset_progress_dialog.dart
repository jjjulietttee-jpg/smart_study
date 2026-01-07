import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_fonts.dart';
import '../../../../core/shared/widgets/primary_button.dart';
import '../../data/constants/reset_progress_dialog_constants.dart';

class ResetProgressDialog extends StatelessWidget {
  final Future<void> Function() onReset;

  const ResetProgressDialog({super.key, required this.onReset});

  static Future<bool?> show(
    BuildContext context, {
    required Future<void> Function() onReset,
  }) async {
    return showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) => ResetProgressDialog(
        onReset: () async {
          // Закрываем диалог сначала
          Navigator.of(dialogContext).pop(true);
          // Затем вызываем сброс (после закрытия диалога)
          await onReset();
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      elevation: 0,
      child: Container(
        padding: const EdgeInsets.all(
          ResetProgressDialogConstants.dialogPadding,
        ),
        decoration: BoxDecoration(
          color: AppColors.cardBg,
          borderRadius: BorderRadius.circular(
            ResetProgressDialogConstants.borderRadius,
          ),
          boxShadow: [
            BoxShadow(
              color: AppColors.errorRed.withOpacity(0.3),
              blurRadius: ResetProgressDialogConstants.shadowBlurRadius,
              offset: Offset(0, ResetProgressDialogConstants.shadowOffsetY),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: ResetProgressDialogConstants.iconContainerSize,
              height: ResetProgressDialogConstants.iconContainerSize,
              decoration: BoxDecoration(
                color: AppColors.errorRed.withOpacity(0.15),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.warning_rounded,
                size: ResetProgressDialogConstants.iconSize,
                color: AppColors.errorRed,
              ),
            ),
            const SizedBox(
              height: ResetProgressDialogConstants.spacingBetweenElements,
            ),
            Text(
              'Reset Progress',
              style: AppFonts.headlineLarge.copyWith(
                color: AppColors.textPrimary,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(
              height: ResetProgressDialogConstants.spacingBetweenElements,
            ),
            Text(
              'Are you sure you want to reset all your progress? This action cannot be undone.',
              style: AppFonts.bodyLarge.copyWith(
                color: AppColors.textSecondary,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(
              height: ResetProgressDialogConstants.spacingBetweenElements * 1.5,
            ),
            PrimaryButton(
              text: 'Reset',
              backgroundColor: AppColors.errorRed,
              onPressed: () => onReset(),
            ),
            const SizedBox(
              height: ResetProgressDialogConstants.buttonSpacing,
            ),
            PrimaryButton(
              text: 'Cancel',
              backgroundColor: AppColors.greyMedium,
              textColor: AppColors.textPrimary,
              onPressed: () => Navigator.of(context).pop(false),
            ),
          ],
        ),
      ),
    );
  }
}
