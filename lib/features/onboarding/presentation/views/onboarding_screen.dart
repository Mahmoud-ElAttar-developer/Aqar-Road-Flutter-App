import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:real_estate_app/core/localization/language_cubit.dart';
import 'package:real_estate_app/core/localization/language_state.dart';
import 'package:real_estate_app/core/theme/app_colors.dart';
import 'package:real_estate_app/core/widgets/custom_primary_button.dart';
import 'package:real_estate_app/features/auth/presentation/views/login_page.dart';
import 'package:real_estate_app/features/home/presentation/views/home_page.dart';
import 'package:real_estate_app/l10n/app_localizations.dart';

import '../widgets/onboarding_page_content.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key, this.onGuestPressed, this.onStarted});

  final VoidCallback? onGuestPressed;
  final VoidCallback? onStarted;

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  late final PageController _pageController;

  int _currentPage = 0;

  final List<String> _images = const [
    'assets/images/onboarding_screen1.jpg',
    'assets/images/onboarding_screen2.jpg',
    'assets/images/onboarding_screen3.jpg',
  ];

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  // void _changePage(int index) {
  //   if (index < 0 || index >= _images.length) return;

  //   _pageController.animateToPage(
  //     index,
  //     duration: const Duration(milliseconds: 400),
  //     curve: Curves.easeInOut,
  //   );
  // }

  void _handlePageChanged(int index) {
    setState(() {
      _currentPage = index;
    });
  }

  void _toggleLanguage(LanguageState state) {
    final currentLanguage = state.locale.languageCode;
    final newLanguage = currentLanguage == 'ar' ? 'en' : 'ar';

    context.read<LanguageCubit>().changeLanguage(newLanguage);
  }

  void _navigateToLogin() {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => const LoginPage()),
    );
  }

  void _navigateToHome() {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => const HomePage()),
    );
  }
  
  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LanguageCubit, LanguageState>(
      builder: (context, languageState) {
        final localizations = AppLocalizations.of(context)!;

        final titles = [
          localizations.luxuryStartsHere,
          localizations.searchPropertyEasily,
          localizations.investWithConfidence,
        ];

        final descriptions = [
          localizations.contactBestAgents,
          localizations.selectedProperties,
          localizations.trustedOpportunities,
        ];

        final languageLabel = languageState.locale.languageCode == 'ar'
            ? 'EN'
            : 'AR';

        return Scaffold(
          body: Stack(
            children: [
              PageView.builder(
                controller: _pageController,
                itemCount: _images.length,
                onPageChanged: _handlePageChanged,
                scrollBehavior: const MaterialScrollBehavior().copyWith(
                  dragDevices: {
                    PointerDeviceKind.touch,
                    PointerDeviceKind.mouse,
                  },
                ),
                physics: const PageScrollPhysics(
                  parent: BouncingScrollPhysics(),
                ),
                allowImplicitScrolling: true,
                itemBuilder: (context, index) {
                  return OnboardingPageContent(
                    imagePath: _images[index],
                    title: titles[index],
                    description: descriptions[index],
                    showSwipeHint: index < _images.length - 1,
                  );
                },
              ),

              // Fixed language and guest buttons.
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                child: SafeArea(
                  child: Padding(
                    padding: EdgeInsets.only(
                      top: 12.h,
                      left: 28.w,
                      right: 28.w,
                    ),
                    child: Directionality(
                      textDirection: TextDirection.ltr,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _TopActionButton(
                            text: languageLabel,
                            onPressed: () => _toggleLanguage(languageState),
                          ),
                          _TopActionButton(
                            text: localizations.guestBrowse,
                            onPressed:
                                widget.onGuestPressed ?? _navigateToHome,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),

              // Fixed page indicator and start button.
              Positioned(
                left: 28.w,
                right: 28.w,
                bottom: 28.h,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(_images.length, (index) {
                        final isActive = index == _currentPage;

                        return AnimatedContainer(
                          duration: const Duration(milliseconds: 250),
                          curve: Curves.easeInOut,
                          margin: EdgeInsets.symmetric(horizontal: 4.w),
                          width: isActive ? 24.w : 8.w,
                          height: 8.h,
                          decoration: BoxDecoration(
                            color: isActive
                                ? AppColors.splashBG
                                : AppColors.splashBG.withValues(alpha: 0.45),
                            borderRadius: BorderRadius.circular(20.r),
                          ),
                        );
                      }),
                    ),
                    SizedBox(height: 24.h),
                    CustomPrimaryButton(
                      text: localizations.startYourRealEstateJourney,
                      onPressed: widget.onStarted ?? _navigateToLogin,
                      backgroundColor: AppColors.splashBG,
                      textColor: AppColors.darkBlue,
                      width: double.infinity,
                      height: 48.h,
                      borderRadius: 16.r,
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _TopActionButton extends StatelessWidget {
  const _TopActionButton({required this.text, required this.onPressed});

  final String text;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.splashBG.withValues(alpha: 0.92),
      borderRadius: BorderRadius.circular(30.r),
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(30.r),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 6.h),
          child: Text(
            text,
            style: TextStyle(
              fontFamily: 'CairoSemiBold',
              fontSize: 13.sp,
              color: AppColors.darkBlue,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}
