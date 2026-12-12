import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:real_estate_app/core/theme/app_colors.dart';
import 'package:real_estate_app/core/theme/app_spacing.dart';
import 'package:real_estate_app/core/widgets/custom_primary_button.dart';
import 'package:real_estate_app/core/widgets/shared_widgets/app_bar_shared/custom_app_bar.dart';
import 'package:real_estate_app/features/profile/data/models/profile_model.dart';
import 'package:real_estate_app/features/profile/presentation/view_models/change_password/change_password_cubit.dart';
import 'package:real_estate_app/features/profile/presentation/view_models/change_password/change_password_state.dart';
import 'package:real_estate_app/features/profile/presentation/widgets/change_password_form.dart';
import 'package:real_estate_app/features/profile/presentation/widgets/change_password_navigation.dart';

class ChangePasswordView extends StatelessWidget {
  const ChangePasswordView({super.key, required this.profile});

  final ProfileModel profile;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ChangePasswordCubit(),
      child: BlocListener<ChangePasswordCubit, ChangePasswordState>(
        listenWhen: (previous, current) => previous.status != current.status,
        listener: (context, state) {
          if (state.isVerifying) {
            navigateToVerification(context, profile);
          } else if (state.status == ChangePasswordStatus.success) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('تم التحقق من الكود بنجاح')),
            );
          }
        },
        child: Scaffold(
          appBar: const CustomAppBar(
            title: 'تغيير كلمة المرور',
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
                          text: 'تغيير كلمة المرور',
                          onPressed: state.isVerifying ? null : cubit.submit,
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
