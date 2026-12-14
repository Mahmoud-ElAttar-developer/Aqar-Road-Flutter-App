import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../favorites/presentation/view_models/favorites_cubit.dart';
import '../../../favorites/presentation/views/favorites_view.dart';
import '../../../notifications/presentation/views/notifications_view.dart';
import '../../data/models/profile_model.dart';
import '../views/change_password_view.dart';
import 'profile_menu_item.dart';
import 'profile_section.dart';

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
                final favoritesCubit = context.read<FavoritesCubit>();

                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => BlocProvider.value(
                      value: favoritesCubit,
                      child: const FavoritesView(),
                    ),
                  ),
                );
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
                    builder: (context) => const NotificationsView(),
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
