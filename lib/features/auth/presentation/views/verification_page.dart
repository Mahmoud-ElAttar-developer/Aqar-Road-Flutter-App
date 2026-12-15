import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:real_estate_app/core/di/injection_container.dart';
import 'package:real_estate_app/core/errors/failure_messages.dart';
import 'package:real_estate_app/core/theme/app_colors.dart';
import 'package:real_estate_app/core/theme/app_spacing.dart';
import 'package:real_estate_app/core/theme/app_text_styles.dart';
import 'package:real_estate_app/core/widgets/custom_dialogs.dart';
import 'package:real_estate_app/core/widgets/custom_otp_field.dart';
import 'package:real_estate_app/core/widgets/custom_primary_button.dart';
import 'package:real_estate_app/core/widgets/shared_widgets/app_bar_shared/custom_app_bar.dart';
import 'package:real_estate_app/features/auth/presentation/view_models/verification/verification_cubit.dart';
import 'package:real_estate_app/features/auth/presentation/view_models/verification/verification_state.dart';
import 'package:real_estate_app/features/auth/presentation/widgets/auth_scroll_body.dart';
import 'package:real_estate_app/features/forgot_password/presentation/widgets/resend_countdown.dart';
import 'package:real_estate_app/l10n/app_localizations.dart';

class VerificationPage extends StatelessWidget {
  const VerificationPage({super.key, required this.email});

  final String email;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<VerificationCubit>(param1: email),
      child: _VerificationView(email: email),
    );
  }
}

class _VerificationView extends StatefulWidget {
  const _VerificationView({required this.email});

  final String email;

  @override
  State<_VerificationView> createState() => _VerificationViewState();
}

class _VerificationViewState extends State<_VerificationView> {
  final _codeController = TextEditingController();

  @override
  void dispose() {
    _codeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final cubit = context.read<VerificationCubit>();

    return MultiBlocListener(
      listeners: [
        BlocListener<VerificationCubit, VerificationState>(
          listenWhen: (previous, current) =>
              previous.status != current.status &&
              current.status == VerificationStatus.success,
          listener: (context, state) {
            CustomDialogs.showSuccess(
              context: context,
              title: l10n.accountCreatedSuccessfully,
              buttonLabel: l10n.done,
              barrierDismissible: false,
              onPressed: () => Navigator.of(context).pop(true),
            );
          },
        ),

        // A new code was requested.
        BlocListener<VerificationCubit, VerificationState>(
          listenWhen: (previous, current) =>
              previous.resendStatus != current.resendStatus &&
              (current.resendStatus == ResendStatus.success ||
                  current.resendStatus == ResendStatus.failure),
          listener: (context, state) {
            final bool sent = state.resendStatus == ResendStatus.success;

            // The old code no longer works, so empty the boxes.
            if (sent) _codeController.clear();

            ScaffoldMessenger.of(context)
              ..hideCurrentSnackBar()
              ..showSnackBar(
                SnackBar(
                  content: Text(
                    sent
                        ? l10n.verificationCodeResent
                        : (state.resendFailure?.userMessage(l10n) ??
                              l10n.unknownError),
                  ),
                ),
              );
          },
        ),
      ],
      child: Scaffold(
        backgroundColor: AppColors.lightGold,
        appBar: const CustomAppBar(showBackButton: true, showLogo: true),
        body: AuthScrollBody(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(height: AppSpacing.v32),
              Text(
                l10n.emailVerificationSent,
                textAlign: TextAlign.center,
                style: AppTextStyles.cairoFont14PrimaryRegularW400(),
              ),
              SizedBox(height: AppSpacing.v8),
              Directionality(
                textDirection: TextDirection.ltr,
                child: Text(
                  widget.email,
                  textAlign: TextAlign.center,
                  style: AppTextStyles.cairoFont14PrimaryRegularW400().copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              SizedBox(height: AppSpacing.v12),
              const Divider(height: 1, color: AppColors.lightGoldActive),
              SizedBox(height: AppSpacing.v16),

              // Code label.
              Text(
                l10n.enterVerificationCode,
                style: AppTextStyles.cairoFont14SecondaryMediumW500(
                  color: AppColors.colorTextPrimary,
                ),
              ),
              SizedBox(height: AppSpacing.v12),

              BlocBuilder<VerificationCubit, VerificationState>(
                buildWhen: (previous, current) =>
                    previous.status != current.status,
                builder: (context, state) {
                  final bool hasError =
                      state.status == VerificationStatus.failure;

                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      CustomOtpField(
                        length: VerificationState.codeLength,
                        controller: _codeController,
                        hasError: hasError,
                        onChanged: cubit.onCodeChanged,
                      ),
                      if (hasError) ...[
                        SizedBox(height: AppSpacing.v8),
                        Text(
                          state.failure?.codeErrorMessage(l10n) ??
                              l10n.unknownError,
                          style: AppTextStyles.cairoFont10SecondaryMediumW500(
                            color: AppColors.redColor,
                            fontSize: 12,
                            height: 1.4,
                          ),
                        ),
                      ],
                    ],
                  );
                },
              ),
              SizedBox(height: AppSpacing.v32),

              // Verify button
              BlocBuilder<VerificationCubit, VerificationState>(
                buildWhen: (previous, current) =>
                    previous.status != current.status ||
                    previous.isCodeComplete != current.isCodeComplete,
                builder: (context, state) {
                  return CustomPrimaryButton(
                    text: l10n.verify,
                    onPressed: cubit.verify,
                    isEnabled: state.isCodeComplete,
                    isLoading: state.isLoading,
                    backgroundColor: AppColors.normalGold,
                    textColor: AppColors.lightGold,
                    hoverColor: AppColors.normalGoldHover,
                    pressedColor: AppColors.normalGoldActive,
                    width: double.infinity,
                  );
                },
              ),
              SizedBox(height: AppSpacing.v16),

              Center(
                child: ResendCountdown(
                  availableInText: l10n.resendCodeIn,
                  resendText: l10n.resendCode,
                  onResend: cubit.resend,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
