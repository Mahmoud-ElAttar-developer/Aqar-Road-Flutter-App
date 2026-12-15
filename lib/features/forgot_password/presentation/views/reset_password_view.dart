import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:real_estate_app/core/theme/app_colors.dart';
import 'package:real_estate_app/core/theme/app_spacing.dart';
import 'package:real_estate_app/core/theme/app_text_styles.dart';
import 'package:real_estate_app/core/widgets/custom_primary_button.dart';
import 'package:real_estate_app/core/widgets/custom_text_field.dart';
import 'package:real_estate_app/core/widgets/shared_widgets/app_bar_shared/custom_app_bar.dart';
import 'package:real_estate_app/features/forgot_password/presentation/view_models/forgot_password_cubit.dart';
import 'package:real_estate_app/features/forgot_password/presentation/view_models/forgot_password_state.dart';
import 'package:real_estate_app/features/forgot_password/presentation/widgets/auth_header.dart';
import 'package:real_estate_app/features/forgot_password/presentation/widgets/auth_stepper.dart';
import 'package:real_estate_app/l10n/app_localizations.dart';
import 'package:real_estate_app/core/widgets/app_messenger.dart';
import 'package:real_estate_app/features/auth/presentation/views/login_page.dart';

class ResetPasswordView extends StatefulWidget {
  const ResetPasswordView({super.key});

  @override
  State<ResetPasswordView> createState() => _ResetPasswordViewState();
}

class _ResetPasswordViewState extends State<ResetPasswordView> {
  final _formKey = GlobalKey<FormState>();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  @override
  void dispose() {
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  Future<void> _resetPassword() async {
    if (!_formKey.currentState!.validate()) return;

    final cubit = context.read<ForgotPasswordCubit>();

    final success = await cubit.resetPassword(_passwordController.text);

    if (!mounted || !success) return;

    final navigator = Navigator.of(context);

    final successMessage = AppLocalizations.of(context)!
        .passwordResetSuccessMessage;

    // Show the global success message before navigating.
    AppMessenger.showSuccess(successMessage);

    cubit.resetFlow();

    // Remove the previous screens and open LoginPage.
    navigator.pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const LoginPage()),
      (route) => false,
    );
  }

  int _passwordStrength(String password) {
    int score = 0;

    if (password.length >= 8) score++;

    if (RegExp(r'[A-Z]').hasMatch(password) &&
        RegExp(r'[a-z]').hasMatch(password)) {
      score++;
    }

    if (RegExp(r'[0-9]').hasMatch(password)) score++;

    if (RegExp(r'[!@#$%^&*(),.?":{}|<>]').hasMatch(password)) {
      score++;
    }

    return score;
  }

  @override
  Widget build(BuildContext context) {
    final localization = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: AppColors.splashBG,
      appBar: const CustomAppBar(
        showBackButton: true,
        showLogo: true,
        showSupport: true,
      ),
      body: BlocBuilder<ForgotPasswordCubit, ForgotPasswordState>(
        builder: (context, state) {
          final cubit = context.read<ForgotPasswordCubit>();

          return SafeArea(
            top: false,
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(
                horizontal: AppSpacing.s16,
                vertical: 12.h,
              ),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Image.asset(
                      'assets/images/reset_password.png',
                      height: 150.h,
                      fit: BoxFit.contain,
                    ),

                    SizedBox(height: 8.h),

                    AuthHeader(
                      title: localization.resetPassword,
                      subtitle: localization.passwordRequirements,
                    ),

                    SizedBox(height: 18.h),

                    const AuthStepper(currentStep: 3),

                    SizedBox(height: 20.h),

                    CustomTextField(
                      controller: _passwordController,
                      label: localization.newPassword,
                      hint: localization.enterPassword,
                      type: CustomTextFieldType.password,
                      textInputAction: TextInputAction.next,
                      validator: cubit.validatePassword,
                      onChanged: (_) => setState(() {}),
                    ),

                    SizedBox(height: 8.h),

                    _PasswordStrengthIndicator(
                      strength: _passwordStrength(_passwordController.text),
                    ),

                    SizedBox(height: 18.h),

                    CustomTextField(
                      controller: _confirmPasswordController,
                      label: localization.confirmNewPassword,
                      hint: localization.confirmNewPassword,
                      type: CustomTextFieldType.password,
                      textInputAction: TextInputAction.done,
                      validator: (value) {
                        return cubit.validateConfirmPassword(
                          value,
                          _passwordController.text,
                        );
                      },
                    ),

                    SizedBox(height: 18.h),

                    _PasswordRequirements(
                      minLength: localization.passwordMinLength,
                      upperLower: localization.passwordUpperLower,
                      number: localization.passwordOneNumber,
                      specialCharacter: localization.passwordSpecialCharacter,
                    ),

                    if (state.errorMessage != null) ...[
                      SizedBox(height: 14.h),
                      Text(
                        state.errorMessage!,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: AppColors.redColor,
                          fontSize: 12.sp,
                        ),
                      ),
                    ],

                    SizedBox(height: 22.h),

                    CustomPrimaryButton(
                      text: localization.resetPassword,
                      onPressed: state.isLoading ? null : _resetPassword,
                      backgroundColor: AppColors.normalGold,
                      textColor: Colors.white,
                      width: double.infinity,
                      isLoading: state.isLoading,
                      isEnabled: !state.isLoading,
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _PasswordStrengthIndicator extends StatelessWidget {
  const _PasswordStrengthIndicator({required this.strength});

  final int strength;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(4, (index) {
        return Expanded(
          child: Container(
            margin: EdgeInsets.only(right: index == 0 ? 0 : 5.w),
            height: 3.h,
            decoration: BoxDecoration(
              color: index < strength
                  ? AppColors.normalGold
                  : AppColors.lightGrey,
              borderRadius: BorderRadius.circular(5.r),
            ),
          ),
        );
      }),
    );
  }
}

class _PasswordRequirements extends StatelessWidget {
  const _PasswordRequirements({
    required this.minLength,
    required this.upperLower,
    required this.number,
    required this.specialCharacter,
  });

  final String minLength;
  final String upperLower;
  final String number;
  final String specialCharacter;

  @override
  Widget build(BuildContext context) {
    final requirements = [minLength, upperLower, number, specialCharacter];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: requirements.map((requirement) {
        return Padding(
          padding: EdgeInsets.only(bottom: 6.h),
          child: Row(
            children: [
              Icon(
                Icons.check_circle_outline,
                size: 14.sp,
                color: AppColors.normalGold,
              ),
              SizedBox(width: 7.w),
              Expanded(
                child: Text(
                  requirement,
                  style: AppTextStyles.cairoFont10SecondaryMediumW500(
                    fontSize: 11,
                  ),
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }
}
