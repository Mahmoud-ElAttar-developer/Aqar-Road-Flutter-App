import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:real_estate_app/core/theme/app_colors.dart';
import 'package:real_estate_app/core/theme/app_spacing.dart';
import 'package:real_estate_app/core/theme/app_text_styles.dart';
import 'package:real_estate_app/core/widgets/custom_primary_button.dart';
import 'package:real_estate_app/core/widgets/shared_widgets/app_bar_shared/custom_app_bar.dart';
import 'package:real_estate_app/features/forgot_password/presentation/view_models/forgot_password_cubit.dart';
import 'package:real_estate_app/features/forgot_password/presentation/widgets/auth_header.dart';
import 'package:real_estate_app/features/forgot_password/presentation/widgets/auth_stepper.dart';
import 'package:real_estate_app/features/forgot_password/presentation/widgets/otp_input_field.dart';
import 'package:real_estate_app/features/forgot_password/presentation/views/reset_password_view.dart';
import 'package:real_estate_app/l10n/app_localizations.dart';

class EmailConfirmationView extends StatefulWidget {
  const EmailConfirmationView({super.key});

  @override
  State<EmailConfirmationView> createState() => _EmailConfirmationViewState();
}

class _EmailConfirmationViewState extends State<EmailConfirmationView> {
  static const int _initialSeconds = 60;

  final _formKey = GlobalKey<FormState>();
  final _otpController = TextEditingController();

  int _remainingSeconds = _initialSeconds;
  Timer? _timer;
  bool _isSending = false;
  bool _isNavigating = false;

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

  Future<void> _continueToResetPassword() async {
    if (_isNavigating) return;

    if (!_formKey.currentState!.validate()) return;

    _isNavigating = true;

    final cubit = context.read<ForgotPasswordCubit>();

    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) =>
            BlocProvider.value(value: cubit, child: const ResetPasswordView()),
      ),
    );

    if (mounted) {
      _isNavigating = false;
    }
  }

  Future<void> _resendLink() async {
    if (_remainingSeconds > 0 || _isSending) return;

    setState(() {
      _isSending = true;
    });

    try {
      final cubit = context.read<ForgotPasswordCubit>();
      final success = await cubit.requestRecovery();

      if (!mounted) return;

      setState(() {
        _isSending = false;
      });

      if (!success) {
        final errorMessage = cubit.state.errorMessage;

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              errorMessage ??
                  'Failed to resend the reset code. Please try again.',
            ),
          ),
        );

        return;
      }

      _otpController.clear();
      cubit.updateOtp('');

      setState(() {
        _remainingSeconds = _initialSeconds;
      });

      _startTimer();
    } catch (_) {
      if (!mounted) return;

      setState(() {
        _isSending = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Something went wrong. Please try again.'),
        ),
      );
    }
  }

  String _formatTime() {
    final minutes = (_remainingSeconds ~/ 60).toString().padLeft(2, '0');
    final seconds = (_remainingSeconds % 60).toString().padLeft(2, '0');

    return '$minutes:$seconds';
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
    final cubit = context.read<ForgotPasswordCubit>();
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';

    final canResend = _remainingSeconds == 0 && !_isSending;

    return Scaffold(
      backgroundColor: AppColors.splashBG,
      appBar: const CustomAppBar(
        showBackButton: true,
        showLogo: true,
        showLanguage: true,
        showSupport: true,
      ),
      body: SafeArea(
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
                  'assets/images/email_confirmation.png',
                  height: 150.h,
                  fit: BoxFit.contain,
                ),

                SizedBox(height: 8.h),

                AuthHeader(
                  title: localization.checkYourEmail,
                  subtitle: localization.emailResetLinkSent,
                ),

                SizedBox(height: 18.h),

                const AuthStepper(currentStep: 2),

                SizedBox(height: 22.h),

                Text(
                  localization.checkSpamFolder,
                  textAlign: TextAlign.center,
                  style: AppTextStyles.cairoFont14SecondaryMediumW500(),
                ),

                SizedBox(height: 20.h),

                Text(
                  isArabic
                      ? 'أدخل رمز التحقق المكوّن من 5 أرقام'
                      : 'Enter the 5-digit verification code',
                  textAlign: TextAlign.center,
                  style: AppTextStyles.cairoFont14PrimaryRegularW400(),
                ),

                SizedBox(height: 14.h),

                OtpInputField(
                  controller: _otpController,
                  onChanged: cubit.updateOtp,
                  onCompleted: (_) => _continueToResetPassword(),
                  validator: cubit.validateOtp,
                ),

                SizedBox(height: 20.h),

                CustomPrimaryButton(
                  text: isArabic ? 'متابعة' : 'Continue',
                  onPressed: _continueToResetPassword,
                  backgroundColor: AppColors.normalGold,
                  textColor: Colors.white,
                  width: double.infinity,
                ),

                SizedBox(height: 18.h),

                if (_remainingSeconds > 0)
                  Text(
                    localization.resendLinkAvailableIn(_formatTime()),
                    textAlign: TextAlign.center,
                    style: AppTextStyles.cairoFont12DarkGoldHoverSemiBoldW600(),
                  ),

                SizedBox(height: 12.h),

                Row(
                  children: [
                    Expanded(
                      child: CustomPrimaryButton(
                        text: localization.changeEmail,
                        onPressed: () => Navigator.pop(context),
                        backgroundColor: AppColors.normalGold,
                        textColor: Colors.white,
                        width: double.infinity,
                      ),
                    ),

                    SizedBox(width: 10.w),

                    Expanded(
                      child: CustomPrimaryButton(
                        text: localization.resendLink,
                        onPressed: canResend ? _resendLink : null,
                        backgroundColor: canResend
                            ? AppColors.normalGold
                            : AppColors.normalGold.withValues(alpha: 0.4),
                        textColor: Colors.white,
                        width: double.infinity,
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 4.h),

                TextButton(
                  onPressed: () {
                    Navigator.of(context).popUntil((route) => route.isFirst);
                  },
                  child: Text(
                    localization.backToLogin,
                    style: AppTextStyles.cairoFont12DarkGoldHoverSemiBoldW600()
                        .copyWith(color: Colors.black, fontSize: 11.sp),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
