import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:real_estate_app/core/di/injection_container.dart';
import 'package:real_estate_app/core/localization/language_cubit.dart';
import 'package:real_estate_app/core/theme/app_colors.dart';
import 'package:real_estate_app/core/theme/app_spacing.dart';
import 'package:real_estate_app/core/theme/app_text_styles.dart';
import 'package:real_estate_app/core/validators/localized_validators.dart';
import 'package:real_estate_app/core/widgets/custom_dialogs.dart';
import 'package:real_estate_app/core/widgets/custom_primary_button.dart';
import 'package:real_estate_app/core/widgets/custom_text_field.dart';
import 'package:real_estate_app/core/widgets/main_layout.dart';
import 'package:real_estate_app/core/widgets/shared_widgets/app_bar_shared/custom_app_bar.dart';
import 'package:real_estate_app/features/auth/presentation/view_models/login/login_cubit.dart';
import 'package:real_estate_app/features/auth/presentation/view_models/login/login_state.dart';
import 'package:real_estate_app/features/auth/presentation/views/register_page.dart';
import 'package:real_estate_app/features/forgot_password/presentation/widgets/auth_header.dart';
import 'package:real_estate_app/features/auth/presentation/widgets/auth_link_row.dart';
import 'package:real_estate_app/features/auth/presentation/widgets/auth_scroll_body.dart';
import 'package:real_estate_app/l10n/app_localizations.dart';

import '../../../forgot_password/presentation/views/forgot_password_view.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<LoginCubit>(),
      child: const _LoginView(),
    );
  }
}

class _LoginView extends StatefulWidget {
  const _LoginView();

  @override
  State<_LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<_LoginView> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;

    FocusScope.of(context).unfocus();

    context.read<LoginCubit>().login(
      email: _emailController.text.trim(),
      password: _passwordController.text,
    );
  }

  void _toggleLanguage() {
    final languageCubit = context.read<LanguageCubit>();
    final bool isArabic = languageCubit.state.locale.languageCode == 'ar';

    languageCubit.changeLanguage(isArabic ? 'en' : 'ar');
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final validators = LocalizedValidators(l10n);

    return BlocListener<LoginCubit, LoginState>(
      listenWhen: (previous, current) =>
          previous.status != current.status &&
          (current.status == LoginStatus.success ||
              current.status == LoginStatus.failure),
      listener: (context, state) {
        if (state.status == LoginStatus.success) {
          CustomDialogs.showSuccess(
            context: context,
            title: l10n.welcomeBack,
            buttonLabel: l10n.done,
            barrierDismissible: false,
            onPressed: () {
              Navigator.of(context).pushReplacement(
                MaterialPageRoute<void>(builder: (_) => const MainLayout()),
              );
            },
          );
        } else if (state.status == LoginStatus.failure) {
          CustomDialogs.showError(
            context: context,
            title: l10n.login,
            message: state.errorMessage ?? l10n.unknownError,
            buttonLabel: l10n.done,
          );
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.lightGold,
        appBar: CustomAppBar(
          showLanguage: true,
          showGuest: true,
          onLanguagePressed: _toggleLanguage,
        ),
        body: AuthScrollBody(
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                AuthHeader(title: l10n.welcomeBack, subtitle: l10n.loginIntro),
                SizedBox(height: AppSpacing.v24),
                // Email.
                CustomTextField(
                  controller: _emailController,
                  label: l10n.email,
                  hint: 'user@example.com',
                  type: CustomTextFieldType.email,
                  textInputAction: TextInputAction.next,
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  validator: validators.email,
                ),
                SizedBox(height: AppSpacing.v16),

                // Password.
                CustomTextField(
                  controller: _passwordController,
                  label: l10n.password,
                  hint: '********',
                  type: CustomTextFieldType.password,
                  textInputAction: TextInputAction.done,
                  validator: validators.required,
                  onFieldSubmitted: (_) => _submit(),
                ),
                SizedBox(height: AppSpacing.v24),

                // Login button.
                BlocBuilder<LoginCubit, LoginState>(
                  buildWhen: (previous, current) =>
                      previous.status != current.status,
                  builder: (context, state) {
                    return CustomPrimaryButton(
                      text: l10n.login,
                      onPressed: _submit,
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

                // Create a new account.
                AuthLinkRow(
                  prefix: l10n.dontHaveAccount,
                  actionLabel: l10n.signUp,
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => const RegisterPage(),
                    ),
                  ),
                ),
                SizedBox(height: AppSpacing.v8),

                // Forgot password.
                Center(
                  child: InkWell(
                    // TODO(navigation): open the forgot password flow.
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const ForgotPasswordView(),
                        ),
                      );
                    },
                    borderRadius: BorderRadius.circular(4),
                    child: Padding(
                      padding: EdgeInsets.symmetric(vertical: AppSpacing.v4),
                      child: Text(
                        l10n.forgotPassword,
                        style:
                            AppTextStyles.cairoFont12DarkGoldHoverSemiBoldW600(),
                      ),
                    ),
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
