
import 'package:flutter/material.dart';

import 'package:real_estate_app/core/widgets/custom_text_field.dart';
import 'package:real_estate_app/core/widgets/custom_phone_field.dart';

import 'package:real_estate_app/core/theme/app_spacing.dart';
import 'package:real_estate_app/core/validators/form_validators.dart';

class EditProfileForm extends StatelessWidget {
  final TextEditingController nameController;
  final TextEditingController emailController;
  final TextEditingController phoneController;

  final String selectedCountryCode;
  final ValueChanged<String> onCountryCodeChanged;

  const EditProfileForm({
    super.key,
    required this.nameController,
    required this.emailController,
    required this.phoneController,
    required this.selectedCountryCode,
    required this.onCountryCodeChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomTextField(
          controller: nameController,
          label: 'الاسم',
          hint: 'أدخل الاسم',
          type: CustomTextFieldType.text,
          textInputAction: TextInputAction.next,
          validator: FormValidators.validateRequired,
        ),

        SizedBox(height: AppSpacing.v16),

        CustomTextField(
          controller: emailController,
          label: 'البريد الإلكتروني',
          hint: 'أدخل البريد الإلكتروني',
          type: CustomTextFieldType.email,
          textInputAction: TextInputAction.next,
          validator: FormValidators.validateEmail,
        ),

        SizedBox(height: AppSpacing.v16),

        CustomPhoneField(
          controller: phoneController,
          label: 'رقم الهاتف',
          hint: 'أدخل رقم الهاتف',
          selectedCountryCode: selectedCountryCode,
          onCountryCodeChanged: onCountryCodeChanged,
          validator: (value, countryCode) {
            return FormValidators.validatePhone(
              value,
              countryCode: countryCode,
            );
          },
        ),
      ],
    );
  }
}
