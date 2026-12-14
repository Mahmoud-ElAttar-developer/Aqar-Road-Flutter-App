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
import 'package:real_estate_app/l10n/app_localizations.dart';

class EmailConfirmationView extends StatefulWidget {
  const EmailConfirmationView({super.key});

  @override
  State<EmailConfirmationView> createState() => _EmailConfirmationViewState();
}

class _EmailConfirmationViewState extends State<EmailConfirmationView> {
  static const int _initialSeconds = 60;

  int _remainingSeconds = _initialSeconds;
  Timer? _timer;
  bool _isSending = false;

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
                  'Failed to resend the reset link. Please try again.',
            ),
          ),
        );

        return;
      }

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
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final localization = AppLocalizations.of(context)!;

    final canResend = _remainingSeconds == 0 && !_isSending;

    return Scaffold(
      backgroundColor: AppColors.splashBG,
      appBar: const CustomAppBar(
        showBackButton: true,
        showLogo: true,
        showSupport: true,
      ),
      body: SafeArea(
        top: false,
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: AppSpacing.s16,
            vertical: 12.h,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Image.asset('assets/images/email_confirmation.png'),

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

              SizedBox(height: 12.h),

              if (_remainingSeconds > 0)
                Text(
                  localization.resendLinkAvailableIn(_formatTime()),
                  textAlign: TextAlign.center,
                  style: AppTextStyles.cairoFont12DarkGoldHoverSemiBoldW600(),
                )
              else
                SizedBox(),

              SizedBox(height: 16.h),

              CustomPrimaryButton(
                text: localization.resendLink,
                onPressed: canResend ? _resendLink : null,
                backgroundColor: canResend
                    ? AppColors.normalGold
                    : AppColors.normalGold.withValues(alpha: 0.4),
                textColor: Colors.white,
                width: double.infinity,
              ),

              SizedBox(height: 10.h),

              OutlinedButton(
                onPressed: () => Navigator.pop(context),
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.colorTextPrimary,
                  side: BorderSide(
                    color: AppColors.normalGold.withValues(alpha: 0.5),
                  ),
                  minimumSize: Size(double.infinity, 44.h),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(7.r),
                  ),
                ),
                child: Text(
                  localization.changeEmail,
                  style: AppTextStyles.cairoFont14PrimaryRegularW400(),
                ),
              ),

              TextButton(
                onPressed: () {
                  Navigator.of(context).popUntil((route) => route.isFirst);
                },
                child: Text(
                  localization.backToLogin,
                  style: AppTextStyles.cairoFont14SecondaryMediumW500(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
