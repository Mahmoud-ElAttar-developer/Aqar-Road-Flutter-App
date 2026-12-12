import 'package:flutter/material.dart';

import 'package:real_estate_app/core/theme/app_spacing.dart';
import 'package:real_estate_app/core/validators/form_validators.dart';
import 'package:real_estate_app/core/widgets/custom_text_field.dart';
import 'package:real_estate_app/features/profile/presentation/widgets/password_strength_indicator.dart';

class ChangePasswordForm extends StatelessWidget {
  const ChangePasswordForm({
    super.key,
    required this.newPasswordController,
    required this.confirmPasswordController,
  });

  final TextEditingController newPasswordController;
  final TextEditingController confirmPasswordController;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // New Password
        CustomTextField(
          controller: newPasswordController,
          label: 'كلمة المرور الجديدة',
          hint: 'أدخل كلمة المرور الجديدة',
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
          label: 'تأكيد كلمة المرور الجديدة',
          hint: 'أعد إدخال كلمة المرور الجديدة',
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
