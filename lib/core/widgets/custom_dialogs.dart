import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:real_estate_app/core/theme/app_colors.dart';
import 'package:real_estate_app/core/theme/app_text_styles.dart';
import 'package:real_estate_app/core/widgets/custom_primary_button.dart';

/// this class contain four dialogs (success dialog, error dialog, alert dialog, confirmation dialog).
class CustomDialogs {
  CustomDialogs._();

  //success dialog
  static Future<void> showSuccess({
    required BuildContext context,
    required String title,
    String? message,
    String buttonLabel = 'Done',
    VoidCallback? onPressed,
    Color? accentColor,
    bool barrierDismissible = true, // closing when tapping outside
  }) {
    return _showMessageDialog(
      context: context,
      title: title,
      message: message,
      icon: Icons.check_circle_rounded,
      accentColor: accentColor ?? Colors.green,
      buttonLabel: buttonLabel,
      onPressed: onPressed,
      barrierDismissible: barrierDismissible,
    );
  }

  //error dialog
  static Future<void> showError({
    required BuildContext context,
    required String title,
    String? message,
    Color? accentColor,
    String buttonLabel = 'OK',
    VoidCallback? onPressed,
    bool barrierDismissible = true,
  }) {
    return _showMessageDialog(
      context: context,
      title: title,
      message: message,
      icon: Icons.error_rounded,
      accentColor: accentColor ?? Theme.of(context).colorScheme.error,
      buttonLabel: buttonLabel,
      onPressed: onPressed,
      barrierDismissible: barrierDismissible,
    );
  }

  //alert dialog
  static Future<void> showAlert({
    required BuildContext context,
    required String title,
    String? message,
    String buttonLabel = 'OK',
    Color? accentColor,
    VoidCallback? onPressed,
    bool barrierDismissible = true,
  }) {
    return _showMessageDialog(
      context: context,
      title: title,
      message: message,
      icon: Icons.info_rounded,
      accentColor: accentColor ?? Theme.of(context).colorScheme.primary,
      buttonLabel: buttonLabel,
      onPressed: onPressed,
      barrierDismissible: barrierDismissible,
    );
  }

  //configration dialog
  static Future<bool?> showConfirmation({
    required BuildContext context,
    required String title,
    String? message,
    String confirmLabel = 'Confirm',
    String cancelLabel = 'Cancel',
    Color? confirmColor,
    bool barrierDismissible = true,
  }) {
    return showDialog(
      context: context,
      barrierDismissible: barrierDismissible,
      builder: (dialogContext) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          title: Text(title),
          content: message == null ? null : Text(message),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),

              child: Text(cancelLabel),
            ),
            FilledButton(
              style: confirmColor == null
                  ? null
                  : FilledButton.styleFrom(backgroundColor: confirmColor),
              onPressed: () => Navigator.of(dialogContext).pop(true),
              child: Text(confirmLabel),
            ),
          ],
        );
      },
    );
  }

  //shared dialog ui
  static Future<void> _showMessageDialog({
    required BuildContext context,
    required String title,
    String? message,
    required IconData icon,
    required Color accentColor,
    required String buttonLabel,
    VoidCallback? onPressed,
    required bool barrierDismissible,
  }) {
    return showDialog<void>(
      context: context,
      barrierDismissible: barrierDismissible,
      builder: (dialogContext) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 64, color: accentColor),
              const SizedBox(height: 16),

              Text(
                title,
                textAlign: TextAlign.center,
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 24.sp),
              ),

              if (message != null && message.trim().isNotEmpty) ...[
                const SizedBox(height: 8),
                Text(message, textAlign: TextAlign.center),
              ],
            ],
          ),
          actionsAlignment: MainAxisAlignment.center,
          actions: [
            CustomPrimaryButton(
              text: buttonLabel,
              onPressed: () {
                Navigator.of(dialogContext).pop();
                onPressed?.call();
              },
              backgroundColor: AppColors.normalGold,
              textColor: Colors.white,
            ),
          ],
        );
      },
    );
  }
}
