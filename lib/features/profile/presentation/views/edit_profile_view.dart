
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';

import 'package:real_estate_app/core/theme/app_colors.dart';
import 'package:real_estate_app/core/theme/app_spacing.dart';

import 'package:real_estate_app/core/widgets/shared_widgets/app_bar_shared/custom_app_bar.dart';
import 'package:real_estate_app/core/widgets/custom_primary_button.dart';

import 'package:real_estate_app/features/profile/data/models/profile_model.dart';
import 'package:real_estate_app/features/profile/data/models/update_profile_request_model.dart';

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

  final ImagePicker _imagePicker = ImagePicker();

  File? _selectedImage;

  late final TextEditingController _nameController;
  late final TextEditingController _emailController;
  late final TextEditingController _phoneController;

  late String _selectedCountryCode;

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

    _selectedCountryCode = widget.profile.countryCode;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  // Pick an image from the device gallery.
  Future<void> _pickImage() async {
    try {
      final XFile? pickedImage = await _imagePicker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 80,
      );

      if (pickedImage == null) return;

      setState(() {
        _selectedImage = File(pickedImage.path);
      });
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('حدث خطأ أثناء اختيار الصورة'),
        ),
      );
    }
  }

  // Validate and save profile data.
  void _saveProfile() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final updatedProfile = UpdateProfileRequestModel(
      name: _nameController.text.trim(),
      email: _emailController.text.trim(),
      countryCode: _selectedCountryCode,
      phone: _phoneController.text.trim(),
    );

    Navigator.pop(context, updatedProfile);
  }

  @override
  Widget build(BuildContext context) {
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
            ProfileAvatar(
              imageUrl: null,
              imageFile: _selectedImage,
              onTap: _pickImage,
            ),

            SizedBox(height: AppSpacing.v24),

            Form(
              key: _formKey,
              child: EditProfileForm(
                nameController: _nameController,
                emailController: _emailController,
                phoneController: _phoneController,
                initialCountryCode: _selectedCountryCode,
                onCountryCodeChanged: (countryCode) {
                  setState(() {
                    _selectedCountryCode = countryCode;
                  });
                },
              ),
            ),

            SizedBox(height: AppSpacing.v32),

            CustomPrimaryButton(
              text: 'حفظ التعديلات',
              onPressed: _saveProfile,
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
