
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:real_estate_app/core/theme/app_colors.dart';
import 'package:real_estate_app/core/theme/app_spacing.dart';

import 'package:real_estate_app/core/widgets/shared_widgets/app_bar_shared/custom_app_bar.dart';
import 'package:real_estate_app/core/widgets/custom_primary_button.dart';

import 'package:real_estate_app/features/profile/data/models/profile_model.dart';
import 'package:real_estate_app/features/profile/data/models/update_profile_request_model.dart';

import 'package:real_estate_app/features/profile/presentation/view_models/edit_profile/edit_profile_cubit.dart';
import 'package:real_estate_app/features/profile/presentation/view_models/edit_profile/edit_profile_state.dart';

import 'package:real_estate_app/features/profile/presentation/widgets/profile_avatar.dart';
import 'package:real_estate_app/features/profile/presentation/widgets/edit_profile_form.dart';

class EditProfileView extends StatefulWidget {
  final ProfileModel profile;

  const EditProfileView({
    super.key,
    required this.profile,
  });

  @override
  State<EditProfileView> createState() => _EditProfileViewState();
}

class _EditProfileViewState extends State<EditProfileView> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _nameController;
  late final TextEditingController _emailController;
  late final TextEditingController _phoneController;

  @override
  void initState() {
    super.initState();

    _nameController = TextEditingController(
      text: widget.profile.name,
    );

    _emailController = TextEditingController(
      text: widget.profile.email,
    );

    _phoneController = TextEditingController(
      text: widget.profile.phone,
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();

    super.dispose();
  }

  void _saveProfile(BuildContext context) {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final updatedProfile = UpdateProfileRequestModel(
      name: _nameController.text.trim(),
      email: _emailController.text.trim(),
      countryCode: context.read<EditProfileCubit>().state.countryCode,
      phone: _phoneController.text.trim(),
    );

    Navigator.pop(context, updatedProfile);
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => EditProfileCubit(
        initialCountryCode: widget.profile.countryCode,
      ),
      child: Builder(
        builder: (context) {
          return Scaffold(
            appBar: const CustomAppBar(
              title: 'تعديل البيانات الشخصية',
              showBackButton: true,
            ),
            body: SingleChildScrollView(
              padding: EdgeInsets.all(AppSpacing.v16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const ProfileAvatar(),

                  SizedBox(height: AppSpacing.v24),

                  Form(
                    key: _formKey,
                    child: BlocBuilder<EditProfileCubit, EditProfileState>(
                      builder: (context, state) {
                        return EditProfileForm(
                          nameController: _nameController,
                          emailController: _emailController,
                          phoneController: _phoneController,
                          selectedCountryCode: state.countryCode,
                          onCountryCodeChanged: (code) {
                            context
                                .read<EditProfileCubit>()
                                .updateCountryCode(code);
                          },
                        );
                      },
                    ),
                  ),

                  SizedBox(height: AppSpacing.v32),

                  CustomPrimaryButton(
                    text: 'حفظ التعديلات',
                    onPressed: () => _saveProfile(context),
                    backgroundColor: AppColors.normalGold,
                    textColor: Colors.white,
                    width: double.infinity,
                    height: 50.h,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
