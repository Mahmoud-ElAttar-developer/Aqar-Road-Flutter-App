
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:real_estate_app/core/theme/app_colors.dart';
import 'package:real_estate_app/core/theme/app_text_styles.dart';
import 'package:real_estate_app/l10n/app_localizations.dart';

const Color navy = Color(0xFF29394D);
const Color muted = Color(0xFF858585);
const Color gold = Color(0xFFC7B46B);

class UserJourneySection extends StatelessWidget {
  const UserJourneySection({super.key});

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          // Section Header
          Text(
            loc.userJourney,
            textAlign: TextAlign.start,
            style: AppTextStyles.cairoFont16BlueBoldW700(),
          ),

          SizedBox(height: 4.h),

          Text(
            loc.smartRealEstateSolutions,
            textAlign: TextAlign.start,
            style: AppTextStyles.cairoFont14PrimaryRegularW400(),
          ),

          SizedBox(height: 22.h),

          // Mini Cards
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: JourneyMiniCard(
                  title: loc.legalReview,
                  description: loc.legalReviewDescription,
                ),
              ),

              SizedBox(width: 14.w),

              Expanded(
                child: JourneyMiniCard(
                  title: loc.directCommunication,
                  description: loc.directCommunicationDescription,
                ),
              ),
            ],
          ),

          SizedBox(height: 24.h),

          // Journey Steps
          JourneyStep(
            icon: Icons.check_circle_outline,
            title: loc.chooseRightProperty,
            description: loc.chooseRightPropertyDescription,
          ),

          JourneyStep(
            icon: Icons.trending_up,
            title: loc.directCommunication,
            description: loc.directCommunicationDescription,
          ),

          JourneyStep(
            icon: Icons.fact_check_outlined,
            title: loc.secureTransaction,
            description: loc.secureTransactionDescription,
          ),
        ],
      ),
    );
  }
}

// --------------------------------------------------
// Journey Mini Card
// --------------------------------------------------

class JourneyMiniCard extends StatelessWidget {
  final String title;
  final String description;

  const JourneyMiniCard({
    super.key,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(
        minHeight: 145.h,
      ),
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: const Color(0xFFF1F0EC),
        borderRadius: BorderRadius.circular(18.r),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            title,
            textAlign: TextAlign.start,
            style: TextStyle(
              color: navy,
              fontSize: 14.sp,
              fontWeight: FontWeight.w800,
            ),
          ),

          SizedBox(height: 8.h),

          Text(
            description,
            textAlign: TextAlign.start,
            style: TextStyle(
              color: muted,
              fontSize: 11.sp,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}

// --------------------------------------------------
// Journey Step
// --------------------------------------------------

class JourneyStep extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;

  const JourneyStep({
    super.key,
    required this.icon,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.only(bottom: 22.h),
      padding: EdgeInsets.symmetric(
        horizontal: 14.w,
        vertical: 15.h,
      ),
      color: AppColors.e2White,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Icon
          Icon(
            icon,
            color: AppColors.normalGold,
            size: 30.sp,
          ),

          SizedBox(width: 12.w),

          // Text Content
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  textAlign: TextAlign.start,
                  style: AppTextStyles.cairoFont14PrimaryRegularW400(),
                ),

                SizedBox(height: 8.h),

                Text(
                  description,
                  textAlign: TextAlign.start,
                  style: AppTextStyles.cairoFont14SecondaryMediumW500(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
