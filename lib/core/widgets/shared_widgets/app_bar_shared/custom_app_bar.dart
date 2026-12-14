import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:real_estate_app/core/theme/app_colors.dart';
import 'package:real_estate_app/core/theme/app_text_styles.dart';
import 'package:real_estate_app/core/widgets/main_layout.dart';
import 'package:real_estate_app/features/chat/presentation/views/chat_view.dart';
import 'package:real_estate_app/features/help_and_legal/presentation/views/help_and_support_view.dart';
import 'package:real_estate_app/features/notifications/presentation/views/notifications_view.dart';
import 'package:real_estate_app/features/profile/presentation/views/profile_view.dart';
import 'package:real_estate_app/features/search/presentation/views/search_view.dart';
import 'package:real_estate_app/features/favorites/presentation/views/favorites_view.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:real_estate_app/features/favorites/presentation/view_models/favorites_cubit.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String? title; // عنوان الصفحة
  final bool showLogo; // إظهار اللوجو
  final bool showBackButton; // إظهار زر الرجوع
  final bool showGuest; // إظهار تصفح كزائر
  final bool showLanguage; // إظهار اللغة
  final bool showFilter; // إظهار الفلتر
  final bool showSupport; // إظهار الدعم
  final bool showShare; // إظهار المشاركة
  final bool showNotifications; // إظهار الإشعارات
  final bool showMessages; // إظهار الرسائل
  final bool showProfile; // إظهار الحساب الشخصي
  final bool showFavorites;
  final VoidCallback? onGuestPressed; // الضغط على تصفح كزائر
  final VoidCallback? onLanguagePressed; // الضغط على تغيير اللغة

  const CustomAppBar({
    super.key,
    this.title,
    this.showLogo = false,
    this.showBackButton = false,
    this.showGuest = false,
    this.showLanguage = false,
    this.showFilter = false,
    this.showSupport = false,
    this.showShare = false,
    this.showNotifications = false,
    this.showMessages = false,
    this.showProfile = false,
    this.showFavorites = false,
    this.onGuestPressed,
    this.onLanguagePressed,
  });

  @override
  Size get preferredSize => Size.fromHeight(showSupport ? 70 : kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    final bool languageInLeading =
        showLanguage && !showBackButton && !showNotifications && !showMessages;
    return Directionality(
      textDirection: TextDirection.ltr,
      child: AppBar(
        leadingWidth:
            (showNotifications ? 48 : 0) +
            (showMessages ? 48 : 0) +
            (showFavorites ? 48 : 0) +
            (showBackButton &&
                    !showNotifications &&
                    !showMessages &&
                    !showFavorites
                ? 56
                : 0),
        backgroundColor: const Color(0xffF8F6F0),
        surfaceTintColor: Colors.transparent,
        scrolledUnderElevation: 0,
        elevation: 0,
        centerTitle: true,

        leading: showNotifications || showMessages || showFavorites
            ? Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (showNotifications)
                    IconButton(
                      onPressed: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => const NotificationsView(),
                          ),
                        );
                      },
                      icon: SvgPicture.asset(
                        'assets/images/notifications_icon.svg',
                        width: 20,
                        height: 20,
                      ),
                    ),
                  if (showMessages)
                    IconButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const ChatView(),
                          ),
                        );
                      },

                      icon: SvgPicture.asset(
                        'assets/images/massage_icon.svg',
                        width: 20,
                        height: 20,
                      ),
                    ),
                  if (showFavorites)
                    IconButton(
                      onPressed: () {
                        final favoritesCubit = context.read<FavoritesCubit>();

                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => BlocProvider.value(
                              value: favoritesCubit,
                              child: const FavoritesView(),
                            ),
                          ),
                        );
                      },
                      icon: const Icon(
                        Icons.favorite_border_rounded,
                        color: Color(0xFFBDA75F),
                        size: 25,
                      ),
                    ),
                ],
              )
            : showBackButton
            ? IconButton(
                onPressed: () => Navigator.maybePop(context),
                icon: const Icon(
                  Icons.arrow_back_ios_new,
                  color: Color(0xFF1C2638),
                  size: 24,
                ),
              )
            : languageInLeading
            ? TextButton(
                onPressed: onLanguagePressed ?? () {},
                child: const Text(
                  'EN',
                  style: TextStyle(
                    color: Color(0xFF1C2638),
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              )
            : null,

        title: showLogo
            ? SvgPicture.asset(
                'assets/images/logo_icon.svg',
                width: 55,
                height: 55,
              )
            : title != null
            ? Text(
                title!,
                style: AppTextStyles.cairoFont12DarkBlueHoverSemiBoldW600(
                  fontSize: 18,
                  color: AppColors.darkerBlue,
                ),
              )
            : null,

        actions: [
          if (showGuest)
            TextButton(
              onPressed: () {
                Navigator.of(context).pushReplacement(
                  MaterialPageRoute(builder: (_) => const MainLayout()),
                );
              },
              child: const Text(
                'تصفح كزائر',
                style: TextStyle(
                  color: Color(0xFF6F643D),
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),

          if (showFilter)
            IconButton(
              onPressed: () {
                Navigator.of(
                  context,
                ).push(MaterialPageRoute(builder: (_) => const SearchView()));
              },
              icon: SvgPicture.asset(
                'assets/images/filter_icon.svg',
                width: 20,
                height: 20,
              ),
            ),

          if (showSupport)
            TextButton(
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => const HelpAndSupportView()),
                );
              },
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SvgPicture.asset(
                    'assets/images/support_icon.svg',
                    width: 20,
                    height: 20,
                  ),
                  const Text(
                    'دعم',
                    style: TextStyle(color: Color(0xFF666666), fontSize: 14),
                  ),
                ],
              ),
            ),

          if (showShare)
            IconButton(
              onPressed: () {},
              icon: SvgPicture.asset(
                'assets/images/share_icon.svg',
                width: 20,
                height: 20,
              ),
            ),

          if (showProfile)
            IconButton(
              onPressed: () {
                Navigator.of(
                  context,
                ).push(MaterialPageRoute(builder: (_) => const ProfileView()));
              },
              icon: const Icon(
                Icons.account_circle_outlined,
                color: Color.fromARGB(255, 12, 45, 108),
                size: 30,
              ),
            ),
        ],
      ),
    );
  }
}
