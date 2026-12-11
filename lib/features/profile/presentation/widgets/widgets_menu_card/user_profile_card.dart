import 'package:flutter/material.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/theme/app_font_family.dart';


class UserProfileCard extends StatelessWidget {
  const UserProfileCard({
    super.key,
    this.name = 'أحمد محمد',
    this.email = 'ahmed@example.com',
    this.phone = '+20 100 123 4567',
    this.avatarImage,
  });

  final String name;
  final String email;
  final String phone;
  final ImageProvider? avatarImage;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: double.infinity,
          constraints: const BoxConstraints(minHeight: 268),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.lightGold,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.e2White),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.05),
                offset: const Offset(0, 1),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Stack(
                clipBehavior: Clip.none,
                children: [
                  CircleAvatar(
                    radius: 48,
                    backgroundColor: AppColors.lightBlue,
                    foregroundImage: avatarImage,
                    child: const Icon(
                      Icons.person_outline,
                      size: 48,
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
                        shape: const CircleBorder(
                          side: BorderSide(
                            color: AppColors.lightGold,
                            width: 2,
                          ),
                        ),
                        child: InkWell(
                          onTap: () {},
                          customBorder: const CircleBorder(),
                          child: Padding(
                            padding: const EdgeInsets.all(5),
                            child: const Icon(
                              Icons.edit_outlined,
                              size: 16,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              Text(
                name,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontFamily: AppFontFamily.cairoBold,
                  fontSize: 16,
                  color: AppColors.colorTextPrimary,
                ),
              ),
              Text(
                email,
                textDirection: TextDirection.ltr,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontFamily: AppFontFamily.cairoRegular,
                  fontSize: 12,
                  color: AppColors.colorTextSecondary,
                ),
              ),
              Text(
                phone,
                textDirection: TextDirection.ltr,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontFamily: AppFontFamily.cairoRegular,
                  fontSize: 11,
                  color: AppColors.colorTextSecondary,
                ),
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  elevation: 0,
                  backgroundColor: AppColors.normalGold,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  textStyle: const TextStyle(
                    fontFamily: AppFontFamily.cairoBold,
                    fontSize: 12,
                  ),
                ),
                child: const Text('تعديل البيانات'),
              ),
            ],
          ),
        ),
        const SizedBox(height: 25),
      ],
    );
  }
}
