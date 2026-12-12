
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:real_estate_app/core/theme/app_colors.dart';
import 'package:real_estate_app/core/theme/app_spacing.dart';

import 'package:real_estate_app/core/widgets/shared_widgets/app_bar_shared/custom_app_bar.dart';
import 'package:real_estate_app/core/widgets/custom_primary_button.dart';

import 'package:real_estate_app/features/profile/data/models/profile_model.dart';
import 'package:real_estate_app/features/profile/presentation/widgets/change_password_form.dart';

import 'package:real_estate_app/features/auth/presentation/view_models/forgot_password_cubit.dart';
import 'package:real_estate_app/features/auth/presentation/view_models/forgot_password_state.dart';
import 'package:real_estate_app/features/auth/presentation/views/verify_code_view.dart';

class ChangePasswordView extends StatefulWidget {
  final ProfileModel profile;

  const ChangePasswordView({
    super.key,
    required this.profile,
  });

  @override
  State<ChangePasswordView> createState() => _ChangePasswordViewState();
}

class _ChangePasswordViewState extends State<ChangePasswordView> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _newPasswordController;
  late final TextEditingController _confirmPasswordController;

  @override
  void initState() {
    super.initState();

    _newPasswordController = TextEditingController();
    _confirmPasswordController = TextEditingController();
  }

  @override
  void dispose() {
    _newPasswordController.dispose();
    _confirmPasswordController.dispose();

    super.dispose();
  }

  void _onPasswordChanged(String value) {
    setState(() {});
  }

  void _changePassword() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final phone = widget.profile.phone;
    final countryCode = widget.profile.countryCode;

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => BlocProvider(
          create: (_) => ForgotPasswordCubit()
            ..changeRecoveryMethod(RecoveryMethod.phone)
            ..updatePhone(phone)
            ..updateCountryCode(countryCode),
          child: VerifyCodeView(
            verificationMessage:
                'تم إرسال كود التحقق إلى رقم الموبايل المسجل بحسابك',
            contactInfo: '$countryCode $phone',
            backButtonText: 'العودة لتغيير كلمة المرور',
            onBack: () {
              Navigator.pop(context);
            },
            onVerified: () {
              Navigator.pop(context);

              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('تم التحقق من الكود بنجاح'),
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(
        title: 'تغيير كلمة المرور',
        showBackButton: true,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(AppSpacing.v16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Form(
              key: _formKey,
              child: ChangePasswordForm(
                newPasswordController: _newPasswordController,
                confirmPasswordController: _confirmPasswordController,
                onPasswordChanged: _onPasswordChanged,
                onConfirmPasswordChanged: _onPasswordChanged,
              ),
            ),

            SizedBox(height: AppSpacing.v32),

            CustomPrimaryButton(
              text: 'تغيير كلمة المرور',
              onPressed: _changePassword,
              backgroundColor: AppColors.normalGold,
              textColor: Colors.white,
              width: double.infinity,
              height: 50.h,
            ),
          ],
        ),
      ),
    );
  }
}
