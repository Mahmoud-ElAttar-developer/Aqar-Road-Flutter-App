import 'package:flutter/material.dart';

import 'package:real_estate_app/core/theme/app_spacing.dart';
import 'package:real_estate_app/core/validators/form_validators.dart';
import 'package:real_estate_app/core/widgets/custom_text_field.dart';
import 'package:real_estate_app/features/profile/presentation/widgets/password_strength_indicator.dart';
import 'package:real_estate_app/l10n/app_localizations.dart';

class ChangePasswordForm extends StatelessWidget {
  const ChangePasswordForm({
    super.key,
    required this.currentPasswordController,
    required this.newPasswordController,
    required this.confirmPasswordController,
  });

  final TextEditingController currentPasswordController;
  final TextEditingController newPasswordController;
  final TextEditingController confirmPasswordController;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Current Password
        CustomTextField(
          controller: currentPasswordController,
          label: l10n.currentPassword,
          hint: l10n.enterCurrentPassword,
          type: CustomTextFieldType.password,
          textInputAction: TextInputAction.next,
          validator: FormValidators.validateRequired,
        ),

        SizedBox(height: AppSpacing.v24),

        // New Password
        CustomTextField(
          controller: newPasswordController,
          label: l10n.newPassword,
          hint: l10n.enterPassword,
          type: CustomTextFieldType.password,
          textInputAction: TextInputAction.next,
          validator: FormValidators.validatePassword,
        ),

        SizedBox(height: AppSpacing.v8),

        ValueListenableBuilder<TextEditingValue>(
          valueListenable: newPasswordController,
          builder: (context, value, _) {
            return PasswordStrengthIndicator(password: value.text);
          },
        ),

        SizedBox(height: AppSpacing.v24),

        // Confirm New Password
        CustomTextField(
          controller: confirmPasswordController,
          label: l10n.confirmNewPassword,
          hint: l10n.confirmNewPassword,
          type: CustomTextFieldType.password,
          textInputAction: TextInputAction.done,
          validator: (value) => FormValidators.validateConfirmPassword(
            value,
            newPasswordController.text,
          ),
        ),

        SizedBox(height: AppSpacing.v8),

        ValueListenableBuilder<TextEditingValue>(
          valueListenable: confirmPasswordController,
          builder: (context, value, _) {
            return PasswordStrengthIndicator(password: value.text);
          },
        ),
      ],
    );
  }
}
