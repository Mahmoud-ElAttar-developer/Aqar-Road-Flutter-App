import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:real_estate_app/core/theme/app_colors.dart';
import 'package:real_estate_app/features/favorites/presentation/view_models/favorites_cubit.dart';
import 'package:real_estate_app/features/favorites/presentation/views/favorites_view.dart';
import 'package:real_estate_app/features/notifications/presentation/views/notifications_view.dart';
import 'package:real_estate_app/features/profile/presentation/views/change_password_view.dart';
import 'package:real_estate_app/l10n/app_localizations.dart';

import 'profile_menu_item.dart';
import 'profile_section.dart';

class ProfileSectionAccount extends StatelessWidget {
  const ProfileSectionAccount({super.key});

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    return Column(
      children: [
        ProfileSection(
          title: loc.account,
          children: [
            ProfileMenuItem(
              title: loc.savedProperties,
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
              title: loc.notifications,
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
              title: loc.changePassword,
              icon: const Icon(Icons.lock_outline),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const ChangePasswordView()),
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
