import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';

import 'package:real_estate_app/core/localization/language_cubit.dart';
import 'package:real_estate_app/core/localization/language_state.dart';
import 'package:real_estate_app/core/theme/app_colors.dart';
import 'package:real_estate_app/core/theme/app_text_styles.dart';
import 'package:real_estate_app/core/widgets/auth_required_dialog.dart';
import 'package:real_estate_app/core/widgets/main_layout.dart';
import 'package:real_estate_app/features/chat/presentation/views/chat_view.dart';
import 'package:real_estate_app/features/help_and_legal/presentation/views/help_and_support_view.dart';
import 'package:real_estate_app/features/notifications/presentation/views/notifications_view.dart';
import 'package:real_estate_app/features/notifications/presentation/widgets/notifications_action.dart';
import 'package:real_estate_app/features/profile/presentation/views/profile_view.dart';
import 'package:real_estate_app/features/search/presentation/views/search_view.dart';
import 'package:real_estate_app/features/favorites/presentation/views/favorites_view.dart';
import 'package:real_estate_app/features/favorites/presentation/view_models/favorites_cubit.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String? title;
  final bool showLogo;
  final bool showBackButton;
  final bool showGuest;
  final bool showLanguage;
  final bool showFilter;
  final bool showSupport;
  final bool showShare;
  final bool showNotifications;
  final bool showMessages;
  final bool showProfile;
  final bool showFavorites;
  final VoidCallback? onGuestPressed;
  final VoidCallback? onLanguagePressed;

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

  Future<void> _runProtectedAction(
    BuildContext context,
    VoidCallback action,
  ) async {
    final canProceed = await AuthRequiredDialog.show(context);

    if (!canProceed || !context.mounted) return;

    action();
  }

  Widget _buildLanguageButton(BuildContext context) {
    return BlocBuilder<LanguageCubit, LanguageState>(
      builder: (context, state) {
        final isArabic = state.locale.languageCode == 'ar';

        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: TextButton(
            onPressed: () {
              context.read<LanguageCubit>().changeLanguage(
                isArabic ? 'en' : 'ar',
              );
            },
            style: TextButton.styleFrom(
              foregroundColor: const Color(0xFF666666),
              padding: const EdgeInsets.symmetric(horizontal: 14),
              minimumSize: const Size(40, 40),
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.language, color: Color(0xFF666666), size: 20),
                Text(
                  isArabic ? 'EN' : 'AR',
                  style: const TextStyle(
                    color: Color(0xFF666666),
                    fontSize: 14,
                    fontWeight: FontWeight.normal,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final bool languageInLeading =
        showLanguage &&
        !showBackButton &&
        !showNotifications &&
        !showMessages &&
        !showFavorites;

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
                    NotificationsAction(
                      onPressed: () {
                        _runProtectedAction(context, () {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (_) => const NotificationsView(),
                            ),
                          );
                        });
                      },
                    ),
                  if (showMessages)
                    IconButton(
                      onPressed: () {
                        _runProtectedAction(context, () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (_) => const ChatView()),
                          );
                        });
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
                        _runProtectedAction(context, () {
                          final favoritesCubit = context.read<FavoritesCubit>();

                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (_) => BlocProvider.value(
                                value: favoritesCubit,
                                child: const FavoritesView(),
                              ),
                            ),
                          );
                        });
                      },
                      icon: const Icon(
                        Icons.favorite_border_outlined,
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
            ? _buildLanguageButton(context)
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

          if (showLanguage && !languageInLeading) _buildLanguageButton(context),

          if (showShare)
            IconButton(
              onPressed: () async {
                final canProceed = await AuthRequiredDialog.show(context);

                if (!canProceed || !context.mounted) return;
              },
              icon: SvgPicture.asset(
                'assets/images/share_icon.svg',
                width: 20,
                height: 20,
              ),
            ),

          if (showProfile)
            IconButton(
              onPressed: () {
                _runProtectedAction(context, () {
                  final favoritesCubit = context.read<FavoritesCubit>();

                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => BlocProvider.value(
                        value: favoritesCubit,
                        child: const ProfileView(showBackButton: true),
                      ),
                    ),
                  );
                });
              },
              icon: const Icon(
                Icons.account_circle_outlined,
                color: Color(0xFF1C2638),
                size: 28,
              ),
            ),
        ],
      ),
    );
  }
}
