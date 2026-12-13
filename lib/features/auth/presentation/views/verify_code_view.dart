
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:real_estate_app/core/theme/app_colors.dart';
import 'package:real_estate_app/core/theme/app_spacing.dart';
import 'package:real_estate_app/core/theme/app_text_styles.dart';
import 'package:real_estate_app/core/widgets/custom_dialogs.dart';
import 'package:real_estate_app/core/widgets/custom_primary_button.dart';
import 'package:real_estate_app/core/widgets/shared_widgets/app_bar_shared/custom_app_bar.dart';

import 'package:real_estate_app/features/forgot_password/presentation/view_models/forgot_password_cubit.dart';
import 'package:real_estate_app/features/forgot_password/presentation/view_models/forgot_password_state.dart';
import 'package:real_estate_app/features/forgot_password/presentation/views/reset_password_view.dart';

import 'package:real_estate_app/features/forgot_password/presentation/widgets/auth_header.dart';
import 'package:real_estate_app/features/forgot_password/presentation/widgets/auth_stepper.dart';
import 'package:real_estate_app/features/forgot_password/presentation/widgets/otp_input_field.dart';

import 'package:real_estate_app/l10n/app_localizations.dart';

class VerifyCodeView extends StatefulWidget {
  final VoidCallback? onVerified;
  final String? verificationMessage;
  final String? contactInfo;
  final VoidCallback? onBack;
  final String? backButtonText;

  const VerifyCodeView({
    super.key,
    this.onVerified,
    this.verificationMessage,
    this.contactInfo,
    this.onBack,
    this.backButtonText,
  });

  @override
  State<VerifyCodeView> createState() => _VerifyCodeViewState();
}

class _VerifyCodeViewState extends State<VerifyCodeView> {
  static const int _initialSeconds = 30;

  final _formKey = GlobalKey<FormState>();
  final _otpController = TextEditingController();

  int _remainingSeconds = _initialSeconds;
  Timer? _timer;
  bool _isResending = false;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  void _startTimer() {
    _timer?.cancel();

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_remainingSeconds <= 1) {
        timer.cancel();

        if (mounted) {
          setState(() {
            _remainingSeconds = 0;
          });
        }
      } else {
        setState(() {
          _remainingSeconds--;
        });
      }
    });
  }

  String _formatTime() {
    final minutes = (_remainingSeconds ~/ 60).toString().padLeft(2, '0');
    final seconds = (_remainingSeconds % 60).toString().padLeft(2, '0');

    return '$minutes:$seconds';
  }

  Future<void> _resendCode() async {
    if (_remainingSeconds > 0 || _isResending) return;

    setState(() {
      _isResending = true;
    });

    try {
      await context.read<ForgotPasswordCubit>().requestRecovery();

      if (!mounted) return;

      setState(() {
        _remainingSeconds = _initialSeconds;
        _isResending = false;
      });

      _startTimer();
    } catch (_) {
      if (!mounted) return;

      setState(() {
        _isResending = false;
      });
    }
  }

  Future<void> _verifyCode() async {
    if (!_formKey.currentState!.validate()) return;

    final cubit = context.read<ForgotPasswordCubit>();
    final isVerified = await cubit.verifyOtp();

    if (!mounted) return;

    if (isVerified) {
      // Custom action when opened from another feature.
      if (widget.onVerified != null) {
        widget.onVerified!();
        return;
      }

      // Default Forgot Password flow.
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => BlocProvider.value(
            value: cubit,
            child: const ResetPasswordView(),
          ),
        ),
      );
    } else {
      final localization = AppLocalizations.of(context)!;

      await CustomDialogs.showError(
        context: context,
        title: localization.verificationCode,
        message: localization.enterVerificationCode,
      );
    }
  }

  void _handleBack() {
    if (widget.onBack != null) {
      widget.onBack!();
      return;
    }

    Navigator.of(context).popUntil((route) => route.isFirst);
  }

  @override
  void dispose() {
    _timer?.cancel();
    _otpController.dispose();
    super.dispose();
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

          final defaultVerificationMessage = isEmail
              ? localization.emailVerificationSent
              : localization.phoneVerificationSent;

          final defaultContactInfo = isEmail
              ? state.email
              : '${state.countryCode} ${state.phone}';

          final verificationMessage =
              widget.verificationMessage ?? defaultVerificationMessage;

          final contactInfo = widget.contactInfo ?? defaultContactInfo;

          final canResend =
              _remainingSeconds == 0 && !_isResending && !state.isLoading;

          return SafeArea(
            top: false,
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: AppSpacing.s16,
                vertical: 12.h,
              ),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Image.asset(
                      'assets/images/email_confirmation.png',
                      height: 155.h,
                      fit: BoxFit.contain,
                    ),

                    SizedBox(height: 8.h),

                    AuthHeader(
                      title: localization.verificationCode,
                      subtitle: verificationMessage,
                    ),

                    SizedBox(height: 18.h),

                    const AuthStepper(currentStep: 2),

                    SizedBox(height: 20.h),

                    if (contactInfo.isNotEmpty)
                      Text(
                        contactInfo,
                        textAlign: TextAlign.center,
                        textDirection: TextDirection.ltr,
                        style: AppTextStyles.cairoFont14SecondaryMediumW500(),
                      ),

                    SizedBox(height: 20.h),

                    Text(
                      localization.enterVerificationCode,
                      textAlign: TextAlign.right,
                      style: AppTextStyles.cairoFont12DarkBlueHoverSemiBoldW600(
                        color: AppColors.colorTextPrimary,
                      ),
                    ),

                    SizedBox(height: 12.h),

                    Form(
                      key: _formKey,
                      child: OtpInputField(
                        controller: _otpController,
                        onChanged: cubit.updateOtp,
                        validator: cubit.validateOtp,
                      ),
                    ),

                    SizedBox(height: 12.h),

                    Center(
                      child: Text(
                        localization.codeNotReceived,
                        style: AppTextStyles.cairoFont10SecondaryMediumW500(),
                      ),
                    ),

                    SizedBox(height: 8.h),

                    Center(
                      child: TextButton(
                        onPressed: canResend ? _resendCode : null,
                        child: Text(
                          _remainingSeconds > 0
                              ? localization.resendAvailableIn(_formatTime())
                              : localization.resendCode,
                          style:
                              AppTextStyles.cairoFont12DarkBlueHoverSemiBoldW600(
                                color: canResend
                                    ? AppColors.darkBlue
                                    : AppColors.colorTextSecondary,
                              ),
                        ),
                      ),
                    ),

                    SizedBox(height: 12.h),

                    CustomPrimaryButton(
                      text: localization.confirm,
                      onPressed: _verifyCode,
                      backgroundColor: AppColors.normalGold,
                      textColor: Colors.white,
                      width: double.infinity,
                      isLoading: state.isLoading,
                      isEnabled: !state.isLoading,
                    ),

                    Center(
                      child: TextButton(
                        onPressed: _handleBack,
                        child: Text(
                          widget.backButtonText ?? localization.backToLogin,
                          style: AppTextStyles.cairoFont10SecondaryMediumW500(
                            color: AppColors.colorTextPrimary,
                          ),
                        ),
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
