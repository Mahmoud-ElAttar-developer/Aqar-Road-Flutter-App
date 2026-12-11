import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:real_estate_app/core/theme/app_colors.dart';
import 'package:real_estate_app/core/widgets/custom_primary_button.dart';
import 'package:real_estate_app/l10n/app_localizations.dart';

class OnboardingPageContent extends StatelessWidget {
  const OnboardingPageContent({
    super.key,
    required this.imagePath,
    required this.title,
    required this.description,
    required this.languageLabel,
    required this.currentPage,
    required this.pageCount,
    required this.onLanguagePressed,
    required this.onGuestPressed,
    required this.onStarted,
    this.showBackButton = false,
    this.onBackPressed,
  });

  final String imagePath;
  final String title;
  final String description;
  final String languageLabel;

  final int currentPage;
  final int pageCount;

  final VoidCallback onLanguagePressed;
  final VoidCallback onGuestPressed;
  final VoidCallback onStarted;

  final bool showBackButton;
  final VoidCallback? onBackPressed;

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;

    return Stack(
      fit: StackFit.expand,
      children: [
        // Background image.
        Image.asset(imagePath, fit: BoxFit.cover, alignment: Alignment.center),

        // Dark gradient for text readability.
        DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Colors.transparent,
                Colors.transparent,
                Colors.black.withValues(alpha: 0.25),
                Colors.black.withValues(alpha: 0.88),
                Colors.black.withValues(alpha: 0.96),
              ],
              stops: const [0.0, 0.35, 0.55, 0.78, 1.0],
            ),
          ),
        ),

        // Foreground content.
        SafeArea(
          child: Stack(
            children: [
              // Top actions.
              Positioned(
                top: 12.h,
                left: 28.w,
                right: 28.w,
                child: Directionality(
                  textDirection: TextDirection.ltr,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _TopActionButton(
                        text: languageLabel,
                        onPressed: onLanguagePressed,
                      ),
                      _TopActionButton(
                        text: localizations.guestBrowse,
                        onPressed: onGuestPressed,
                      ),
                    ],
                  ),
                ),
              ),

              // Back button on pages after the first.
              if (showBackButton)
                PositionedDirectional(
                  start: 12.w,
                  bottom: 218.h,
                  child: IconButton(
                    onPressed: onBackPressed,
                    icon: const Icon(
                      Icons.arrow_back_rounded,
                      color: Colors.white,
                      size: 30,
                    ),
                  ),
                ),

              // Bottom content.
              Positioned(
                left: 28.w,
                right: 28.w,
                bottom: 28.h,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      title,
                      textAlign: TextAlign.start,
                      style: TextStyle(
                        fontFamily: 'CairoBold',
                        fontSize: 22.sp,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                        height: 1.5,
                      ),
                    ),

                    SizedBox(height: 8.h),

                    Text(
                      description,
                      textAlign: TextAlign.start,
                      style: TextStyle(
                        fontFamily: 'CairoSemiBold',
                        fontSize: 15.sp,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                        height: 1.7,
                      ),
                    ),

                    SizedBox(height: 20.h),

                    // Onboarding page indicator.
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(pageCount, (index) {
                        final isActive = index == currentPage;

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
                      onPressed: onStarted,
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
        ),
      ],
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
