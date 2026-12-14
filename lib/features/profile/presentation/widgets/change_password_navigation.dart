import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:real_estate_app/features/forgot_password/presentation/view_models/forgot_password_cubit.dart';
import 'package:real_estate_app/features/forgot_password/presentation/view_models/forgot_password_state.dart';
import 'package:real_estate_app/features/auth/presentation/views/verify_code_view.dart';
import 'package:real_estate_app/features/profile/data/models/profile_model.dart';
import 'package:real_estate_app/features/profile/presentation/view_models/change_password/change_password_cubit.dart';

import '../../../../core/di/injection_container.dart';
import '../../../forgot_password/data/repositories/forgot_password_repository.dart';

Future<void> navigateToVerification(
  BuildContext context,
  ProfileModel profile,
) async {
  final phone = profile.phone;
  final countryCode = profile.countryCode;

  final verified = await Navigator.push<bool>(
    context,
    MaterialPageRoute<bool>(
      builder: (routeContext) => BlocProvider(
        create: (_) =>
            ForgotPasswordCubit(repository: getIt<ForgotPasswordRepository>())
              ..changeRecoveryMethod(RecoveryMethod.phone)
              ..updatePhone(phone)
              ..updateCountryCode(countryCode),
        child: VerifyCodeView(
          verificationMessage:
              'تم إرسال كود التحقق إلى رقم الموبايل المسجل بحسابك',
          contactInfo: '$countryCode $phone',
          backButtonText: 'العودة لتغيير كلمة المرور',
          onBack: () => Navigator.pop(routeContext, false),
          onVerified: () => Navigator.pop(routeContext, true),
        ),
      ),
    ),
  );

  if (!context.mounted) return;

  context.read<ChangePasswordCubit>().finishVerification(
    verified: verified == true,
  );
}
