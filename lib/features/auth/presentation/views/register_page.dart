import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:real_estate_app/core/di/injection_container.dart';
import 'package:real_estate_app/core/errors/failure_messages.dart';
import 'package:real_estate_app/core/theme/app_colors.dart';
import 'package:real_estate_app/core/theme/app_spacing.dart';
import 'package:real_estate_app/core/validators/localized_validators.dart';
import 'package:real_estate_app/core/widgets/custom_checkbox.dart';
import 'package:real_estate_app/core/widgets/custom_dialogs.dart';
import 'package:real_estate_app/core/widgets/custom_dropdown_field.dart';
import 'package:real_estate_app/core/widgets/custom_phone_field.dart';
import 'package:real_estate_app/core/widgets/custom_primary_button.dart';
import 'package:real_estate_app/core/widgets/custom_text_field.dart';
import 'package:real_estate_app/core/widgets/password_strength_indicator.dart';
import 'package:real_estate_app/core/widgets/shared_widgets/app_bar_shared/custom_app_bar.dart';
import 'package:real_estate_app/features/auth/data/models/user_role.dart';
import 'package:real_estate_app/features/auth/presentation/view_models/register/register_cubit.dart';
import 'package:real_estate_app/features/auth/presentation/view_models/register/register_state.dart';
import 'package:real_estate_app/features/auth/presentation/views/verification_page.dart';
import 'package:real_estate_app/features/forgot_password/presentation/widgets/auth_header.dart';
import 'package:real_estate_app/features/auth/presentation/widgets/auth_link_row.dart';
import 'package:real_estate_app/features/auth/presentation/widgets/auth_scroll_body.dart';
import 'package:real_estate_app/l10n/app_localizations.dart';

class RegisterPage extends StatelessWidget {
  const RegisterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<RegisterCubit>(),
      child: const _RegisterView(),
    );
  }
}

class _RegisterView extends StatefulWidget {
  const _RegisterView();

  @override
  State<_RegisterView> createState() => _RegisterViewState();
}

class _RegisterViewState extends State<_RegisterView> {
  final _formKey = GlobalKey<FormState>();
  final _firstNameController = TextEditingController();
  final _lastNameController = TextEditingController();
  final _usernameController = TextEditingController();
  final _nationalIdController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _usernameController.dispose();
    _nationalIdController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _submit() {
    final bool isFormValid = _formKey.currentState!.validate();

    FocusScope.of(context).unfocus();

    context.read<RegisterCubit>().submit(
      isFormValid: isFormValid,
      userName: _usernameController.text,
      firstName: _firstNameController.text,
      lastName: _lastNameController.text,
      nationalId: _nationalIdController.text,
      email: _emailController.text,
      phone: _phoneController.text,
      password: _passwordController.text,
      confirmPassword: _confirmPasswordController.text,
    );
  }

  Future<void> _openVerification(BuildContext context, String email) async {
    final bool? confirmed = await Navigator.of(context).push<bool>(
      MaterialPageRoute<bool>(builder: (_) => VerificationPage(email: email)),
    );

    if (confirmed == true && context.mounted) {
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final validators = LocalizedValidators(l10n);
    final cubit = context.read<RegisterCubit>();

    return MultiBlocListener(
      listeners: [
        BlocListener<RegisterCubit, RegisterState>(
          listenWhen: (previous, current) =>
              previous.status != current.status &&
              current.status == RegisterStatus.success,
          listener: (context, state) =>
              _openVerification(context, state.registeredEmail),
        ),

        // Registration rejected by the server
        BlocListener<RegisterCubit, RegisterState>(
          listenWhen: (previous, current) =>
              previous.status != current.status &&
              current.status == RegisterStatus.failure,
          listener: (context, state) {
            CustomDialogs.showError(
              context: context,
              title: l10n.registrationFailed,
              message: state.failure?.userMessage(l10n) ?? l10n.unknownError,
              buttonLabel: l10n.ok,
            );
          },
        ),
      ],
      child: Scaffold(
        backgroundColor: AppColors.lightGold,
        appBar: const CustomAppBar(
          showBackButton: true,
          showLogo: true,
          showGuest: true,
          // TODO(navigation): onGuestPressed -> open the home screen as guest.
        ),
        body: AuthScrollBody(
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                AuthHeader(
                  title: l10n.createYourAccount,
                  subtitle: l10n.loginIntro,
                ),
                SizedBox(height: AppSpacing.v24),

                // First name and last name side by side.
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: CustomTextField(
                        controller: _firstNameController,
                        label: l10n.firstName,
                        hint: l10n.enterFirstName,
                        textInputAction: TextInputAction.next,
                        autovalidateMode: AutovalidateMode.onUserInteraction,
                        validator: validators.required,
                      ),
                    ),
                    SizedBox(width: AppSpacing.s12),
                    Expanded(
                      child: CustomTextField(
                        controller: _lastNameController,
                        label: l10n.lastName,
                        hint: l10n.enterLastName,
                        textInputAction: TextInputAction.next,
                        autovalidateMode: AutovalidateMode.onUserInteraction,
                        validator: validators.required,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: AppSpacing.v16),

                // Username.
                CustomTextField(
                  controller: _usernameController,
                  label: l10n.enterUsername,
                  hint: l10n.username,
                  textInputAction: TextInputAction.next,
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  validator: validators.required,
                ),
                SizedBox(height: AppSpacing.v16),

                // National ID
                CustomTextField(
                  controller: _nationalIdController,
                  label: l10n.nationalId,
                  hint: l10n.nationalIdHint,
                  type: CustomTextFieldType.phone,
                  textInputAction: TextInputAction.next,
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  validator: validators.nationalId,
                ),
                SizedBox(height: AppSpacing.v16),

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

                // Phone number.
                CustomPhoneField(
                  controller: _phoneController,
                  label: l10n.phoneNumber,
                  hint: '1XX XXX XXXX',
                  validator: validators.phone,
                  onCountryCodeChanged: cubit.changeCountryCode,
                ),
                SizedBox(height: AppSpacing.v16),

                // Account type (buyer or property owner).
                CustomDropdownField<UserRole>(
                  label: l10n.accountType,
                  hint: l10n.selectAccountType,
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  onChanged: cubit.changeRole,
                  validator: (role) =>
                      role == null ? l10n.requiredField : null,
                  items: [
                    DropdownMenuItem(
                      value: UserRole.buyer,
                      child: Text(l10n.roleBuyer),
                    ),
                    DropdownMenuItem(
                      value: UserRole.seller,
                      child: Text(l10n.roleOwner),
                    ),
                  ],
                ),
                SizedBox(height: AppSpacing.v16),

                // Password.
                CustomTextField(
                  controller: _passwordController,
                  label: l10n.password,
                  hint: '********',
                  type: CustomTextFieldType.password,
                  textInputAction: TextInputAction.next,
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  validator: validators.newPassword,
                  onChanged: cubit.onPasswordChanged,
                ),
                SizedBox(height: AppSpacing.v8),

                // Password strength.
                BlocBuilder<RegisterCubit, RegisterState>(
                  buildWhen: (previous, current) =>
                      previous.passwordStrength != current.passwordStrength,
                  builder: (context, state) {
                    return PasswordStrengthIndicator(
                      strength: state.passwordStrength,
                      label: l10n.passwordStrength,
                    );
                  },
                ),
                SizedBox(height: AppSpacing.v16),

                // Confirm password.
                CustomTextField(
                  controller: _confirmPasswordController,
                  label: l10n.confirmPassword,
                  hint: '********',
                  type: CustomTextFieldType.password,
                  textInputAction: TextInputAction.done,
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  validator: (value) => validators.confirmPassword(
                    value,
                    _passwordController.text,
                  ),
                  onFieldSubmitted: (_) => _submit(),
                ),
                SizedBox(height: AppSpacing.v16),

                // Agreement checkbox.
                BlocBuilder<RegisterCubit, RegisterState>(
                  buildWhen: (previous, current) =>
                      previous.acceptedTerms != current.acceptedTerms ||
                      previous.showTermsError != current.showTermsError,
                  builder: (context, state) {
                    return CustomCheckbox(
                      value: state.acceptedTerms,
                      onChanged: cubit.toggleTerms,
                      label: l10n.agreeToInformation,
                      errorText: state.showTermsError
                          ? l10n.mustConfirmInformation
                          : null,
                    );
                  },
                ),
                SizedBox(height: AppSpacing.v16),

                // Create account button.
                BlocBuilder<RegisterCubit, RegisterState>(
                  buildWhen: (previous, current) =>
                      previous.status != current.status,
                  builder: (context, state) {
                    return CustomPrimaryButton(
                      text: l10n.createAccount,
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

                // Back to login.
                AuthLinkRow(
                  prefix: l10n.alreadyHaveAccount,
                  actionLabel: l10n.signIn,
                  onTap: () => Navigator.of(context).pop(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
