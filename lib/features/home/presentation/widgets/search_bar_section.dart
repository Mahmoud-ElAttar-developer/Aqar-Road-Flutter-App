import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:real_estate_app/core/theme/app_colors.dart';
import 'package:real_estate_app/features/search/presentation/views/search_view.dart';
import 'package:real_estate_app/l10n/app_localizations.dart';

class SearchBarSection extends StatelessWidget {
  const SearchBarSection({super.key});

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    return Container(
      width: 358.w,
      height: 48.h,
      padding: EdgeInsets.symmetric(horizontal: 12.w),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: AppColors.e2White, width: 1.5.w),
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Directionality(
        textDirection: TextDirection.ltr,
        child: Row(
          children: [
            // Search Icon
            Icon(
              Icons.search,
              color: AppColors.colorTextSecondary,
              size: 18.sp,
            ),

            SizedBox(width: 10.w),

            // Search TextField
            Expanded(
              child: TextField(
                readOnly: true,
                onTap: () {
                  Navigator.of(
                    context,
                  ).push(MaterialPageRoute(builder: (_) => const SearchView()));
                },

                decoration: InputDecoration(
                  hintText: loc.searchPropertyHint,
                  hintStyle: TextStyle(
                    fontSize: 14.sp,
                    color: AppColors.colorTextSecondary,
                  ),
                  border: InputBorder.none,
                  enabledBorder: InputBorder.none,
                  focusedBorder: InputBorder.none,
                  isDense: true,
                  contentPadding: EdgeInsets.zero,
                ),
              ),
            ),

            SizedBox(width: 10.w),

            GestureDetector(
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => const SearchView(openFilterOnStart: true),
                  ),
                );
              },
              child: Container(
                width: 41.w,
                height: 35.h,
                decoration: BoxDecoration(
                  color: AppColors.normalGold,
                  borderRadius: BorderRadius.circular(17.r),
                ),
                child: Icon(Icons.tune, color: Colors.white, size: 18.sp),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
