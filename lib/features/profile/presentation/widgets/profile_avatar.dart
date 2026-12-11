  import 'dart:io';

  import 'package:flutter/material.dart';
  import 'package:flutter_screenutil/flutter_screenutil.dart';
  import 'package:image_picker/image_picker.dart';

  import '../../../../core/theme/app_colors.dart';

  class ProfileAvatar extends StatefulWidget {
    const ProfileAvatar({super.key});

    @override
    State<ProfileAvatar> createState() => _ProfileAvatarState();
  }

  class _ProfileAvatarState extends State<ProfileAvatar> {
    File? selectedImage;

    Future<void> pickImage() async {
      try {
        final XFile? image = await ImagePicker().pickImage(
          source: ImageSource.gallery,
          imageQuality: 80,
        );

        if (image == null || !mounted) return;

        setState(() {
          selectedImage = File(image.path);
        });
      } catch (e) {
        if (!mounted) return;

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('حدث خطأ أثناء اختيار الصورة')),
        );
      }
    }

    @override
    Widget build(BuildContext context) {
      return Stack(
        clipBehavior: Clip.none,
        children: [
          CircleAvatar(
            radius: 48.r,
            backgroundColor: AppColors.lightBlue,
            foregroundImage: selectedImage != null
                ? FileImage(selectedImage!)
                : null,
            child: Icon(
              Icons.person_outline,
              size: 48.sp,
              color: AppColors.normalBlue,
            ),
          ),
          Positioned(
            right: 0,
            bottom: 0,
            child: Tooltip(
              message: 'تغيير الصورة',
              child: Material(
                color: AppColors.normalBlue,
                shape: CircleBorder(
                  side: BorderSide(color: AppColors.lightGold, width: 2.w),
                ),
                child: InkWell(
                  onTap: pickImage,
                  customBorder: const CircleBorder(),
                  child: Padding(
                    padding: EdgeInsets.all(5.r),
                    child: Icon(
                      Icons.edit_outlined,
                      size: 16.sp,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      );
    }
  }
