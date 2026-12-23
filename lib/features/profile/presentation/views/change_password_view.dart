import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:real_estate_app/core/di/injection_container.dart';
import 'package:real_estate_app/core/theme/app_colors.dart';
import 'package:real_estate_app/core/theme/app_spacing.dart';
import 'package:real_estate_app/core/widgets/app_messenger.dart';
import 'package:real_estate_app/core/widgets/custom_primary_button.dart';
import 'package:real_estate_app/core/widgets/shared_widgets/app_bar_shared/custom_app_bar.dart';
import 'package:real_estate_app/features/profile/presentation/view_models/change_password/change_password_cubit.dart';
import 'package:real_estate_app/features/profile/presentation/view_models/change_password/change_password_state.dart';
import 'package:real_estate_app/features/profile/presentation/widgets/change_password_form.dart';
import 'package:real_estate_app/l10n/app_localizations.dart';

class ChangePasswordView extends StatelessWidget {
  const ChangePasswordView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<ChangePasswordCubit>(),
      child: BlocListener<ChangePasswordCubit, ChangePasswordState>(
        listenWhen: (previous, current) => previous.status != current.status,
        listener: (context, state) {
          final l10n = AppLocalizations.of(context)!;

          if (state.status == ChangePasswordStatus.success) {
            AppMessenger.showSuccess(l10n.passwordChangedSuccessfully);
          } else if (state.status == ChangePasswordStatus.failure) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  state.errorMessage?.isNotEmpty == true
                      ? state.errorMessage!
                      : l10n.unknownError,
                ),
              ),
            );
          }
        },
        child: Scaffold(
          backgroundColor: AppColors.lightGold,
          appBar: CustomAppBar(
            title: AppLocalizations.of(context)!.changePassword,
            showBackButton: true,
          ),
          body: Builder(
            builder: (context) {
              final cubit = context.read<ChangePasswordCubit>();

              return SingleChildScrollView(
                padding: EdgeInsets.all(AppSpacing.v16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Form(
                      key: cubit.formKey,
                      child: ChangePasswordForm(
                        currentPasswordController:
                            cubit.currentPasswordController,
                        newPasswordController: cubit.newPasswordController,
                        confirmPasswordController:
                            cubit.confirmPasswordController,
                      ),
                    ),
                    SizedBox(height: AppSpacing.v32),
                    BlocBuilder<ChangePasswordCubit, ChangePasswordState>(
                      buildWhen: (previous, current) =>
                          previous.status != current.status,
                      builder: (context, state) {
                        return CustomPrimaryButton(
                          text: state.isLoading
                              ? AppLocalizations.of(context)!.loading
                              : AppLocalizations.of(context)!.changePassword,
                          onPressed: state.isLoading ? null : cubit.submit,
                          backgroundColor: AppColors.normalGold,
                          textColor: Colors.white,
                          width: double.infinity,
                          height: 50.h,
                        );
                      },
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
