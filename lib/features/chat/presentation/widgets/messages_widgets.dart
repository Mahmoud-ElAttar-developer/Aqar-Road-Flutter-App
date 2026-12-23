import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:real_estate_app/core/theme/app_colors.dart';
import 'package:real_estate_app/core/theme/app_text_styles.dart';
import 'package:real_estate_app/features/chat/data/models/fake_message_model.dart';
import 'package:real_estate_app/l10n/app_localizations.dart';

class MessagesSearchBar extends StatelessWidget {
  final ValueChanged<String> onChanged;

  const MessagesSearchBar({super.key, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    final localization = AppLocalizations.of(context)!;

    return Container(
      height: 44.h,
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 12.w),
      decoration: BoxDecoration(
        border: Border.all(width: 1.w, color: const Color(0xFFE0E2E7)),
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Row(
        children: [
          SvgPicture.asset('assets/icons/search.svg'),
          SizedBox(width: 4.w),
          Expanded(
            child: TextField(
              onChanged: onChanged,
              textAlign: TextAlign.start,
              decoration: InputDecoration(
                hintText: localization.searchMessagesHint,
                hintStyle: AppTextStyles.cairoFont14PrimaryRegularW400(
                  fontSize: 12,
                  height: 1.0,
                  color: const Color(0xff6b7280),
                ),
                border: InputBorder.none,
                isCollapsed: true,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class MessagesFilterTabs extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onChanged;

  const MessagesFilterTabs({
    super.key,
    required this.selectedIndex,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final localization = AppLocalizations.of(context)!;

    final filters = [
      localization.allMessagesFilter,
      localization.readMessagesFilter,
      localization.unreadMessagesFilter,
    ];

    return Row(
      children: List.generate(filters.length, (index) {
        final isSelected = selectedIndex == index;

        return Expanded(
          child: GestureDetector(
            onTap: () => onChanged(index),
            child: Container(
              width: 116.w,
              height: 31.h,
              margin: EdgeInsets.symmetric(horizontal: 4.w),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: isSelected ? AppColors.normalGold : Colors.transparent,
                border: Border.all(
                  width: 1.w,
                  color: isSelected
                      ? AppColors.normalGold
                      : AppColors.normalBlue,
                ),
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Text(
                filters[index],
                style: AppTextStyles.cairoFont12DarkBlueHoverSemiBoldW600(
                  color: isSelected
                      ? const Color(0xfff5f2e8)
                      : AppColors.colorTextPrimary,
                  height: 1.0,
                ),
              ),
            ),
          ),
        );
      }),
    );
  }
}

class MessageCard extends StatelessWidget {
  final FakeMessageModel message;

  const MessageCard({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(10.w),
      decoration: BoxDecoration(
        color: const Color(0xFFFAF9F5),
        border: Border.all(width: 0.5.w, color: const Color(0xFFC1C7CF)),
        borderRadius: BorderRadius.circular(12.r),
      ),
      height: 115.h,
      width: double.infinity,
      alignment: Alignment.center,
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12.r),
            child: message.image != null
                ? Image.asset(
                    message.image!,
                    width: 82.w,
                    height: 82.w,
                    fit: BoxFit.cover,
                  )
                : Container(
                    width: 82.w,
                    height: 82.w,
                    color: const Color(0xFFE8E5DC),
                    child: Icon(
                      Icons.person,
                      size: 30.sp,
                      color: const Color(0xFF999589),
                    ),
                  ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  message.name,
                  textAlign: TextAlign.start,
                  style: AppTextStyles.cairoFont12DarkBlueHoverSemiBoldW600(
                    fontSize: 16,
                    height: 1.0,
                    color: const Color(0xff000000),
                  ),
                ),
                SizedBox(height: 12.h),
                Text(
                  message.property,
                  textAlign: TextAlign.start,
                  style: AppTextStyles.cairoFont12DarkBlueHoverSemiBoldW600(
                    fontSize: 14,
                    height: 1.0,
                    color: const Color(0xff74777f),
                  ),
                ),
                SizedBox(height: 12.h),
                Text(
                  message.appointment,
                  textAlign: TextAlign.start,
                  style: AppTextStyles.cairoFont12DarkBlueHoverSemiBoldW600(
                    fontSize: 14,
                    height: 1.0,
                    color: const Color(0xff74777f),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
