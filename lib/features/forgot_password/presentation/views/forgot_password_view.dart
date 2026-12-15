import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:real_estate_app/core/di/injection_container.dart';
import 'package:real_estate_app/core/theme/app_colors.dart';
import 'package:real_estate_app/core/theme/app_spacing.dart';
import 'package:real_estate_app/core/theme/app_text_styles.dart';
import 'package:real_estate_app/core/widgets/custom_phone_field.dart';
import 'package:real_estate_app/core/widgets/custom_primary_button.dart';
import 'package:real_estate_app/core/widgets/custom_text_field.dart';
import 'package:real_estate_app/core/widgets/shared_widgets/app_bar_shared/custom_app_bar.dart';
import 'package:real_estate_app/features/forgot_password/presentation/view_models/forgot_password_cubit.dart';
import 'package:real_estate_app/features/forgot_password/presentation/view_models/forgot_password_state.dart';
import 'package:real_estate_app/features/forgot_password/presentation/views/email_confirmation_view.dart';
import 'package:real_estate_app/features/auth/presentation/views/verify_code_view.dart';
import 'package:real_estate_app/features/forgot_password/presentation/widgets/auth_header.dart';
import 'package:real_estate_app/features/forgot_password/presentation/widgets/auth_stepper.dart';
import 'package:real_estate_app/l10n/app_localizations.dart';

class ForgotPasswordView extends StatelessWidget {
  const ForgotPasswordView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<ForgotPasswordCubit>(),
      child: const _ForgotPasswordContent(),
    );
  }
}

class _ForgotPasswordContent extends StatefulWidget {
  const _ForgotPasswordContent();

  @override
  State<_ForgotPasswordContent> createState() => _ForgotPasswordContentState();
}

class _ForgotPasswordContentState extends State<_ForgotPasswordContent> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    final cubit = context.read<ForgotPasswordCubit>();
    final method = cubit.state.recoveryMethod;

    final success = await cubit.requestRecovery();

    if (!mounted || !success) return;

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => BlocProvider.value(
          value: cubit,
          child: method == RecoveryMethod.email
              ? const EmailConfirmationView()
              : const VerifyCodeView(),
        ),
      ),
    );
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
          final isEmail = state.recoveryMethod == RecoveryMethod.email;

          return SafeArea(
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
                      'assets/images/forgot_password.png',
                      height: 155.h,
                      fit: BoxFit.contain,
                    ),
                    SizedBox(height: 8.h),
                    AuthHeader(
                      title: localization.forgotPassword,
                      subtitle: localization.enterEmailOrPhoneForReset,
                    ),
                    SizedBox(height: 18.h),
                    const AuthStepper(currentStep: 1),
                    SizedBox(height: 22.h),
                    if (isEmail)
                      CustomTextField(
                        controller: _emailController,
                        label: localization.email,
                        hint: 'user@example.com',
                        type: CustomTextFieldType.email,
                        textInputAction: TextInputAction.done,
                        onChanged: cubit.updateEmail,
                        validator: cubit.validateEmail,
                      )
                    else
                      CustomPhoneField(
                        controller: _phoneController,
                        label: localization.phoneNumber,
                        hint: localization.phoneNumber,
                        onChanged: cubit.updatePhone,
                        onCountryCodeChanged: cubit.updateCountryCode,
                        validator: (value, countryCode) {
                          return cubit.validatePhone(value);
                        },
                      ),
                    SizedBox(height: 12.h),
                    Text(
                      localization.checkLinkedEmail,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 11.sp,
                        color: AppColors.colorTextSecondary,
                      ),
                    ),
                    SizedBox(height: 20.h),
                    if (state.errorMessage != null)
                      Padding(
                        padding: EdgeInsets.only(bottom: 12.h),
                        child: Text(
                          state.errorMessage!,
                          textAlign: TextAlign.center,
                          style: TextStyle(color: Colors.red, fontSize: 12.sp),
                        ),
                      ),
                    CustomPrimaryButton(
                      text: localization.sendVerificationCode,
                      onPressed: _submit,
                      backgroundColor: AppColors.normalGold,
                      textColor: Colors.white,
                      width: double.infinity,
                      isLoading: state.isLoading,
                      isEnabled: !state.isLoading,
                    ),
                    SizedBox(height: 16.h),
                    Center(
                      child: Text(
                        localization.or,
                        style: AppTextStyles.cairoFont14PrimaryRegularW400(),
                      ),
                    ),
                    SizedBox(height: 16.h),
                    OutlinedButton(
                      onPressed: state.isLoading
                          ? null
                          : () {
                              cubit.changeRecoveryMethod(
                                isEmail
                                    ? RecoveryMethod.phone
                                    : RecoveryMethod.email,
                              );
                              _emailController.clear();
                              _phoneController.clear();
                            },
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppColors.colorTextPrimary,
                        side: BorderSide(
                          color: AppColors.colorTextSecondary.withValues(
                            alpha: 0.5,
                          ),
                        ),
                        minimumSize: Size(double.infinity, 46.h),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(7.r),
                        ),
                      ),
                      child: Text(
                        isEmail
                            ? localization.resetPasswordByPhone
                            : localization.resetPasswordByEmail,
                        style: AppTextStyles.cairoFont14PrimaryRegularW400(),
                      ),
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
