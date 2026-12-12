import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:real_estate_app/core/di/injection_container.dart';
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
import 'package:real_estate_app/l10n/app_localizations.dart';

class VerificationPage extends StatelessWidget {
  const VerificationPage({super.key, required this.phoneNumber});

  final String phoneNumber;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<VerificationCubit>(param1: phoneNumber),
      child: const _VerificationView(),
    );
  }
}

class _VerificationView extends StatelessWidget {
  const _VerificationView();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final cubit = context.read<VerificationCubit>();

    return BlocListener<VerificationCubit, VerificationState>(
      listenWhen: (previous, current) =>
          previous.status != current.status &&
          current.status == VerificationStatus.success,
      listener: (context, state) {
        // TODO(navigation): continue to the main screen once login is real.
        CustomDialogs.showSuccess(
          context: context,
          title: l10n.accountCreatedSuccessfully,
          buttonLabel: l10n.done,
          barrierDismissible: false,
          onPressed: () =>
              Navigator.of(context).popUntil((route) => route.isFirst),
        );
      },
      child: Scaffold(
        appBar: const CustomAppBar(showBackButton: true, showLogo: true),
        body: AuthScrollBody(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(height: AppSpacing.v32),

              // Explanation.
              Text(
                l10n.phoneVerificationSent,
                textAlign: TextAlign.center,
                style: AppTextStyles.cairoFont14PrimaryRegularW400(),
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

              // Code boxes.
              CustomOtpField(
                length: VerificationState.codeLength,
                onChanged: cubit.onCodeChanged,
              ),
              SizedBox(height: AppSpacing.v32),

              // Verify button (enabled once every digit is entered).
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
            ],
          ),
        ),
      ),
    );
  }
}
