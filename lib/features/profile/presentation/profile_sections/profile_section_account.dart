import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../core/theme/app_colors.dart';
import '../../data/models/profile_model.dart';
import '../views/change_password_view.dart';
import '../views/notifications/notifications_screen.dart';
import '../widgets/widgets_menu_card/profile_menu_item.dart';
import '../widgets/widgets_menu_card/profile_section.dart';


class ProfileSectionAccount extends StatelessWidget {
  const ProfileSectionAccount({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ProfileSection(
          title: 'الحساب',
          children: [
            ProfileMenuItem(
              title: 'العقارات المفضلة',
              icon: const Icon(Icons.favorite_border),
              onTap: () {
                // Navigator.push(...);
              },
            ),
            const Divider(),
            ProfileMenuItem(
              title: 'الإشعارات',
              icon: SvgPicture.asset(
                'assets/images/notifications_icon.svg',
                width: 20.w,
                height: 20.h,
                colorFilter: const ColorFilter.mode(
                  AppColors.normalBlue,
                  BlendMode.srcIn,
                ),
              ),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const NotificationsScreen(),
                  ),
                );
              },
            ),
            const Divider(),
            ProfileMenuItem(
              title: 'تغيير كلمة المرور',
              icon: const Icon(Icons.lock_outline),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const ChangePasswordView(
                      profile: ProfileModel(
                        id: '1',
                        name: 'Test User',
                        email: 'test@example.com',
                        countryCode: '+20',
                        phone: '01000000000',
                      ),
                    ),
                  ),
                );
              },
            ),
          ],
        ),
        SizedBox(height: 25.h),
      ],
    );
  }
}
